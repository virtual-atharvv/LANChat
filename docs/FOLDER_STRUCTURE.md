# LANChat — Full Folder Structure

```text
LAN/
├── android/
│   └── app/
│       ├── build.gradle.kts
│       └── src/main/
│           ├── AndroidManifest.xml
│           └── kotlin/com/lanchat/app/
│               ├── MainActivity.kt
│               ├── MulticastLockPlugin.kt        # Native MethodChannel for WifiManager.MulticastLock
│               └── ChatForegroundService.kt      # Persistent battery-aware foreground service
├── ios/
│   └── Runner/
│       └── Info.plist                            # Bonjour (_lanchat._tcp) + local network permissions
├── protos/
│   └── lanchat.proto                             # Canonical Protobuf v1 wire schema
├── docs/
│   ├── ARCHITECTURE.md                           # Diagrams, protocol spec, threat model, trade-offs
│   ├── FOLDER_STRUCTURE.md                       # This file
│   └── QA_CHECKLIST.md                           # Manual field-test checklist
├── lib/
│   ├── main.dart                                 # App entrypoint, error boundary, ProviderScope
│   ├── app.dart                                  # MaterialApp.router, theme, lifecycle observer
│   ├── core/
│   │   ├── constants/app_constants.dart          # Ports, multicast IP, caps, timeouts
│   │   ├── errors/failures.dart                  # Typed Failure & Exception hierarchy
│   │   ├── theme/app_theme.dart                  # Material 3 dark-first theme & color tokens
│   │   └── utils/
│   │       ├── lamport_clock.dart                # Logical Lamport clock
│   │       ├── logger.dart                       # Redacting logger (zero plaintext)
│   │       └── ulid.dart                         # 128-bit monotonic ULID generator
│   ├── domain/
│   │   ├── entities/
│   │   │   ├── peer.dart
│   │   │   ├── room.dart
│   │   │   ├── message.dart
│   │   │   └── file_transfer.dart
│   │   ├── repositories/
│   │   │   ├── chat_repository.dart
│   │   │   ├── discovery_repository.dart
│   │   │   ├── file_repository.dart
│   │   │   └── security_repository.dart
│   │   └── usecases/
│   │       ├── host_election.dart
│   │       ├── send_message.dart
│   │       └── sync_history.dart
│   ├── data/
│   │   ├── crypto/
│   │   │   ├── crypto_engine.dart                # Ed25519, X25519 Noise XX, ChaCha20-Poly1305, Argon2id
│   │   │   ├── key_store.dart                    # Secure storage wrapper
│   │   │   └── sender_keys.dart                  # Group room sender key ratchet & rotation
│   │   ├── db/
│   │   │   ├── app_database.dart                 # Drift + SQLCipher database & DAOs
│   │   │   └── tables.dart                       # Peers, Rooms, Messages, Reactions, FileTransfers
│   │   ├── discovery/
│   │   │   ├── discovery_service.dart            # Coordinates NSD + UDP Multicast + Manual/QR
│   │   │   ├── mdns_discovery.dart               # _lanchat._tcp via nsd
│   │   │   └── udp_beacon_discovery.dart         # 239.255.77.1:45821 multicast beacon
│   │   ├── protocol/
│   │   │   ├── frame_codec.dart                  # 4-byte length-prefixed Protobuf codec + validation
│   │   │   ├── lanchat_pb.dart                   # Protobuf v1 message models
│   │   │   └── rate_limiter.dart                 # Per-peer token-bucket rate limiter
│   │   ├── transport/
│   │   │   ├── mesh_transport.dart               # WebSocket server/client mesh + relay + backoff
│   │   │   ├── network_monitor.dart              # Wi-Fi/hotspot change & client-isolation probe
│   │   │   └── file_stream_service.dart          # 256 KB chunked resumable SHA-256 file transfer
│   │   └── repositories/
│   │       ├── chat_repository_impl.dart
│   │       ├── discovery_repository_impl.dart
│   │       ├── file_repository_impl.dart
│   │       └── security_repository_impl.dart
│   └── presentation/
│       ├── providers/
│       │   └── app_providers.dart                # Riverpod providers & notifiers
│       ├── router/
│       │   └── app_router.dart                   # GoRouter navigation
│       ├── screens/
│       │   ├── onboarding_screen.dart            # < 20s name + avatar color setup
│       │   ├── home_shell.dart                   # Bottom nav: Nearby, Chats, Diagnostics, Settings
│       │   ├── nearby_radar_screen.dart          # Animated radar-style live peers
│       │   ├── chats_screen.dart                 # Rooms & 1:1 DMs list + local search
│       │   ├── chat_view_screen.dart             # Bubbles, swipe-to-reply, reactions, attachments
│       │   ├── room_creator_screen.dart          # Public LAN / private passphrase / QR join
│       │   ├── peer_profile_screen.dart          # Fingerprint QR verification + TOFU warning
│       │   ├── network_diagnostics_screen.dart   # MulticastLock, IP, client-isolation test
│       │   └── settings_screen.dart              # Profile, TTL defaults, foreground service
│       └── widgets/
│           ├── message_bubble.dart
│           ├── radar_painter.dart
│           └── skeleton_loader.dart
└── test/
    ├── unit/
    │   ├── crypto_engine_test.dart
    │   ├── frame_codec_test.dart
    │   ├── host_election_test.dart
    │   ├── sync_history_test.dart
    │   └── ulid_lamport_test.dart
    └── integration/
        └── multi_peer_mesh_test.dart
```
