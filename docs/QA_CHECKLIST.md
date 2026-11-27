# LANChat — Manual Field QA Checklist

Test on **at least 2 physical Android devices** (plus optional iOS device) with **mobile data disabled**.

| Scenario | Steps to Execute | Expected Result | Pass/Fail |
| :--- | :--- | :--- | :--- |
| **1. Router Wi-Fi Discovery** | Launch LANChat on Device A & B on same Wi-Fi AP. | Both peers appear on Nearby Radar within **< 3s**; Diagnostics shows `MulticastLock: Held` and `mDNS: Running`. | [ ] |
| **2. Mobile Hotspot** | Enable Wi-Fi Hotspot on Device A; connect Device B to A's hotspot. | Peers discover each other via mDNS or UDP beacon; messaging latency **< 100ms**. | [ ] |
| **3. Wi-Fi Client Isolation** | Connect A & B to a router/guest Wi-Fi with AP Isolation enabled. | Diagnostics flags **Wi-Fi Client Isolation Detected** and shows actionable hotspot remediation. | [ ] |
| **4. Airplane Mode + Wi-Fi** | Turn on Airplane Mode, then re-enable Wi-Fi only (no cellular/internet). | Discovery, E2EE chat, and 100 MB file transfer work with zero errors. | [ ] |
| **5. Peer Crash & Reconnect** | Force-kill Device A (`adb shell am force-stop com.lanchat.app`), send 5 messages from B, relaunch A. | B queues messages; upon A's relaunch, gossip `SYNC_REQ`/`SYNC_RES` backfills all 5 messages with `delivered`/`read` ticks. | [ ] |
| **6. Host Election Failover** | A hosts a room with B & C; kill A. | B & C wait 15s (3 missed heartbeats), deterministically elect lowest `peerId` as new relay host. | [ ] |
| **7. IP / Network Switch** | Switch A & B from Router Wi-Fi to Hotspot while app is open. | `NetworkMonitor` detects IP change; reconnects with exponential backoff + jitter. | [ ] |
| **8. 100 MB File Transfer** | Send a ~100 MB video/zip from A to B; also test cancel mid-transfer. | Streams in 256 KiB chunks without OOM; SHA-256 verifies on completion; cancel stops immediately. | [ ] |
| **9. TOFU & QR Verification** | Scan B's QR on A; verify "Verified" badge; simulate key change. | Verified badge appears; key change triggers loud red warning banner. | [ ] |
| **10. Background Service** | Background LANChat on B; send message from A. | Persistent foreground notification keeps socket alive; message arrives immediately. | [ ] |
