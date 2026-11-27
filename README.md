# LANChat

**Serverless, offline-first, end-to-end-encrypted chat over local Wi-Fi & hotspots.**  
No internet, no cloud, no central server.

- **Architecture & Protocol Spec:** [docs/ARCHITECTURE.md](docs/ARCHITECTURE.md)
- **Folder Structure:** [docs/FOLDER_STRUCTURE.md](docs/FOLDER_STRUCTURE.md)
- **Manual QA Checklist:** [docs/QA_CHECKLIST.md](docs/QA_CHECKLIST.md)

---

## Kali Linux Setup, Build & ADB Commands

### 1. Install Flutter SDK & Android Toolchain (Kali Linux)
```bash
sudo apt update && sudo apt install -y curl git unzip xz-utils zip libglu1-mesa clang cmake ninja-build pkg-config libgtk-3-dev adb openjdk-17-jdk
mkdir -p ~/development && cd ~/development
curl -O https://storage.googleapis.com/flutter_infra_release/releases/stable/linux/flutter_linux_3.24.5-stable.tar.xz
tar xf flutter_linux_3.24.5-stable.tar.xz
echo 'export PATH="$HOME/development/flutter/bin:$PATH"' >> ~/.bashrc
source ~/.bashrc
flutter doctor
```

### 2. Fetch Dependencies & Generate Drift Code
```bash
cd /home/elliot/LAN
flutter pub get
dart run build_runner build --delete-conflicting-outputs
```

*(Optional)* Regenerate Protobuf stubs if you edit `protos/lanchat.proto`:
```bash
sudo apt install -y protobuf-compiler
dart pub global activate protoc_plugin
protoc --dart_out=lib/data/protocol -Iprotos protos/lanchat.proto
```

### 3. Static Analysis & Tests
```bash
flutter analyze
flutter test test/unit/
flutter test test/integration/multi_peer_mesh_test.dart
```

### 4. Build & Deploy to Android via ADB
```bash
# Check connected devices
adb devices

# Run debug build on connected Android phone
flutter run

# Build release APK
flutter build apk --release

# Install release APK via ADB
adb install -r build/app/outputs/flutter-apk/app-release.apk
```
