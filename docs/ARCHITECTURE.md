# LANChat — Architecture & Protocol Specification

> **Status:** Production Design (Phase 1: Foundation)  
> **Scope:** Serverless, offline-first, end-to-end-encrypted LAN/hotspot chat for Android (primary) and iOS.

---

## 1. System Overview & Clean Architecture

LANChat operates with **zero internet, zero cloud, and zero central servers**. Every device is an equal peer running a local WebSocket server, an mDNS/UDP discovery engine, an encrypted SQLCipher database (Drift), and a Noise XX + Sender-Key cryptographic engine.

```mermaid
flowchart TB
    subgraph Presentation["Presentation Layer (Flutter + Riverpod)"]
        Screens["Screens: Onboarding, Nearby Radar, Chats, Chat View, Room Creator, Peer QR, Diagnostics, Settings"]
        Controllers["Riverpod Notifiers / AsyncNotifiers"]
        Screens --> Controllers
    end

    subgraph Domain["Domain Layer (Pure Dart)"]
        Entities["Entities: Peer, Room, Message, FileTransfer, SessionKey"]
        Repos["Repository Interfaces"]
        UseCases["Use Cases: SendMessage, SyncHistory, VerifyPeer, HostElection, FileTransfer"]
        Controllers --> UseCases
        UseCases --> Repos
    end

    subgraph Data["Data Layer"]
        DriftDB["Drift + SQLCipher Local DB"]
        Crypto["Crypto Engine: Ed25519, X25519 Noise XX, ChaCha20-Poly1305, Sender Keys, Argon2id"]
        Keystore["Android Keystore / iOS Keychain (flutter_secure_storage)"]
        Discovery["Discovery: NSD (_lanchat._tcp) + UDP Multicast (239.255.77.1:45821) + Manual/QR"]
        Transport["Transport: WebSocket Mesh + Host Relay + Chunked File Stream"]
        FgService["Android Foreground Service + MulticastLock"]
    end

    Repos -.-> DriftDB
    Repos -.-> Crypto
    Crypto --> Keystore
    Repos -.-> Discovery
    Repos -.-> Transport
    Transport --> FgService
```

---

## 2. Discovery, Mesh Topology & Deterministic Host Election

### 2.1 Three-Tier Discovery
1. **Primary — mDNS / DNS-SD (`_lanchat._tcp`):** Advertises `{peerId, displayName, avatarColor, pubKeyFingerprint, port, protoVersion}` via platform NSD (`nsd` package). Target discovery time: **< 3s** on standard Wi-Fi.
2. **Fallback 1 — UDP Multicast Beacon (`239.255.77.1:45821`):** Every **3s**, each peer broadcasts a compact signed `PRESENCE` datagram. Requires Android `WifiManager.MulticastLock`.
3. **Fallback 2 — Manual IP / QR Code Join:** Encodes `lanchat://join?ip=<ip>&port=<port>&id=<peerId>&fp=<ed25519_fp>` so peers on networks with multicast blocked (or hotspot edge cases) can connect directly.

### 2.2 Hybrid Mesh + Host-Relay Topology & Election
- **Direct Mesh:** Peers connect directly over WebSocket (`ws://<ip>:<port>/lanchat`) whenever mutually reachable.
- **Host Relay Mode:** A room creator (or elected host) acts as a **blind ciphertext relay** for peers behind partial Wi-Fi client isolation or asymmetric hotspot routing. Because all payloads are E2EE (Noise XX for DMs, Sender Keys for rooms), the relay cannot read message contents.
- **Deterministic Failover Election:** If the current host misses **3 consecutive heartbeats (15s)**, all connected peers run a deterministic election:
  - Candidate set: all currently reachable room members sorted lexicographically by `peerId` (UUID/Ed25519-derived ID).
  - **Lowest `peerId`** promotes itself to relay host and broadcasts a signed `PRESENCE` update with `isHost = true`.
  - No split-brain consensus needed: deterministic ordering guarantees all peers converge on the same successor as long as membership views converge via gossip.

```mermaid
sequenceDiagram
    participant A as Peer A (Host, id=01A)
    participant B as Peer B (id=02B)
    participant C as Peer C (id=03C)

    A->>B: HEARTBEAT (every 5s)
    A->>C: HEARTBEAT (every 5s)
    Note over A: Peer A crashes / leaves Wi-Fi
    B--xA: Heartbeat timeout (15s)
    C--xA: Heartbeat timeout (15s)
    Note over B,C: Deterministic Election: min(activePeerIds) == 02B
    B->>C: PRESENCE (role=HOST, epoch+1, sig_B)
    C->>B: WebSocket connect / rebind relay
```

---

## 3. Wire Protocol Specification (v1)

### 3.1 Frame Format
Every WebSocket binary message and TCP stream frame uses a **4-byte big-endian length prefix** followed by a serialized `LanFrame` Protobuf message:

```text
+-------------------------------+---------------------------------------+
| uint32_be payload_length      | LanFrame (Protobuf v1)                |
| (4 bytes, max 512 KiB)        | (payload_length bytes)                |
+-------------------------------+---------------------------------------+
```

- **Hardening caps:**
  - `MAX_FRAME_BYTES = 524,288` (512 KiB) — accommodates a 256 KiB encrypted file chunk + Protobuf overhead + AEAD tag. Any frame exceeding this cap immediately closes the socket.
  - Unknown `protocol_version` (`!= 1`) is rejected with close code `4001` (`UNSUPPORTED_VERSION`).
  - Per-peer token-bucket rate limiter: **60 frames/sec** burst, **20 frames/sec** sustained (file transfer streams use a dedicated chunk window).

### 3.2 Frame Types (`FrameType` enum)
| Type | Direction | Purpose |
| :--- | :--- | :--- |
| `HELLO` | Bidirectional | Noise XX handshake / identity Ed25519 key + ephemeral X25519 key + signature |
| `PRESENCE` | Broadcast / Relay | Peer online/away status, displayName, avatarColor, host flag, Lamport clock |
| `MSG` | Peer / Room | Encrypted chat message (text, reply, reaction, edit, delete, pin) with ULID + Lamport clock |
| `ACK` | Receiver → Sender | Delivery confirmation (`delivered` state) for a specific `message_id` |
| `READ` | Receiver → Sender | Read receipt (`read` state) up to `message_id` / Lamport clock |
| `TYPING` | Peer / Room | Ephemeral typing indicator (throttled to 1 per 2s, not persisted) |
| `FILE_OFFER` | Sender → Receiver | File metadata: `file_id`, name, size, mime, `sha256`, chunk_size (256 KiB), thumbnail |
| `FILE_CHUNK` | Sender → Receiver | Encrypted 256 KiB chunk: `file_id`, `chunk_index`, `ciphertext` |
| `FILE_ACK` | Receiver → Sender | Chunk/transfer acknowledgment + resume offset (`next_chunk_index`) |
| `SYNC_REQ` | Reconnecting Peer | Gossip sync request: `room_id`, known `(peer_id -> max_lamport_clock)` vector |
| `SYNC_RES` | Responding Peer | Batch of missed encrypted `MSG` envelopes since requested vector |

---

## 4. Ordering, Reliability & Gossip Sync

1. **Message IDs:** 128-bit **ULID** (48-bit millisecond timestamp + 80-bit CSPRNG, monotonic within the same millisecond). Provides globally unique, lexicographically sortable IDs without a central coordinator.
2. **Lamport Clocks:** Every `MSG` carries `lamport_ts = max(local_clock, received_clock) + 1`. Ties are broken deterministically by `(lamport_ts, sender_peer_id, message_id)`.
3. **Idempotent Delivery:** `messages.id` is the primary key in Drift/SQLite; duplicate deliveries are silently ignored and re-ACKed.
4. **Delivery State Machine:** `queued` → `sent` (written to socket) → `delivered` (`ACK` received) → `read` (`READ` received). Offline messages remain `queued` and flush automatically on reconnect with exponential backoff + jitter (`1s, 2s, 4s, 8s, 16s, max 30s` + ±20% jitter).
5. **Gossip History Sync:** On peer connect or room join, peers exchange `SYNC_REQ` containing their per-sender high-water Lamport clocks (or last 500 message ULIDs). Peers reply with `SYNC_RES` containing missed encrypted envelopes, enabling late joiners and partitioned peers to backfill seamlessly.

---

## 5. Security Architecture & Threat Model

### 5.1 Cryptographic Primitives
- **Identity:** **Ed25519** keypair generated on first launch; private key stored in Android Keystore / iOS Keychain via `flutter_secure_storage`. `peerId` = lowercase hex of first 16 bytes of `SHA-256(ed25519_public_key)`.
- **1:1 Sessions (Noise XX):**
  - Ephemeral + static **X25519** key agreement authenticated by Ed25519 signatures in `HELLO`.
  - Symmetric cipher: **ChaCha20-Poly1305** with 96-bit nonces (`epoch || counter`) and associated data (`protocol_version || room_id || sender_id || message_id`).
- **Group Rooms (Sender Keys):**
  - Each member generates a 32-byte random `SenderKey` per room and distributes it pairwise over Noise XX 1:1 channels.
  - On **member leave / kick**, remaining members rotate their `SenderKey` (forward secrecy against departed members).
- **Private Passphrase Rooms:** Room passphrase is stretched via **Argon2id** (`m=65536 KiB, t=3, p=1`) with the `room_id` as salt to derive a room admission key.
- **Local Storage:** SQLite database encrypted at rest with **SQLCipher** (256-bit AES), key stored in Android Keystore / iOS Keychain.

### 5.2 Threat Model Matrix
| Threat | Mitigation |
| :--- | :--- |
| Passive Wi-Fi sniffing | All messages, files, and metadata inside `MSG`/`FILE_CHUNK` are ChaCha20-Poly1305 encrypted. |
| Rogue peer / MITM impersonation | Noise XX binds static Ed25519 identity; TOFU + QR fingerprint verification; loud UI warning if an existing peer's public key changes. |
| Malicious host relay | Relay only forwards opaque encrypted frames; cannot decrypt payloads or forge sender signatures. |
| Malformed / oversized frames (DoS) | Strict 512 KiB frame cap, Protobuf field validation, per-peer rate limiter, version check. |
| Device theft / forensic extraction | SQLCipher DB encryption + hardware-backed Keystore/Keychain; zero plaintext logging in release or debug builds. |
| Wi-Fi Client Isolation (AP Isolation) | Active probe detects asymmetric reachability; Host-Relay mode + clear in-app Network Diagnostics guide. |

---

## 6. Key Trade-Off Decisions

1. **WebSocket over TCP + Noise XX (Application-Layer E2EE) vs. TLS with Self-Signed Certs:**
   - *Decision:* Plain TCP/WebSocket carrying Noise XX encrypted frames.
   - *Why:* Self-signed TLS certificates on iOS/Android require custom `SecurityContext` trust overrides and complicate relay forwarding (a relay would terminate TLS). Application-layer Noise XX gives true end-to-end encryption even through a host relay.
2. **Pure Mesh + Deterministic Host Relay vs. Pure Mesh Only:**
   - *Decision:* Hybrid mesh with automatic host relay fallback.
   - *Why:* Many public/hotel/university routers enable **Wi-Fi Client Isolation**, blocking peer-to-peer traffic unless routed through a device on a different interface (e.g., hotspot host).
3. **Drift + SQLCipher vs. Hive/Isar:**
   - *Decision:* Drift over SQLCipher.
   - *Why:* Relational queries (FTS/local search, unread counts, composite ordering by `(lamport_ts, sender_id)`, foreign keys for attachments/reactions) and battle-tested AES-256 encryption at rest.
4. **Hand-authored Protobuf-compatible Codec + `.proto` Schema:**
   - *Decision:* Maintain canonical `protos/lanchat.proto` alongside deterministic Dart `protobuf` message classes.
   - *Why:* Guarantees zero-friction compilation and full wire compatibility with `protoc --dart_out`.
