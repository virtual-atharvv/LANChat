import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lanchat/core/constants/app_constants.dart';
import 'package:lanchat/data/crypto/crypto_engine.dart';
import 'package:lanchat/data/crypto/key_store.dart';
import 'package:lanchat/data/crypto/sender_keys.dart';
import 'package:lanchat/data/db/app_database.dart';
import 'package:lanchat/data/discovery/discovery_service.dart';
import 'package:lanchat/data/repositories/chat_repository_impl.dart';
import 'package:lanchat/data/repositories/discovery_repository_impl.dart';
import 'package:lanchat/data/repositories/file_repository_impl.dart';
import 'package:lanchat/data/repositories/security_repository_impl.dart';
import 'package:lanchat/data/transport/file_stream_service.dart';
import 'package:lanchat/data/transport/mesh_transport.dart';
import 'package:lanchat/data/transport/network_monitor.dart';
import 'package:lanchat/domain/entities/file_transfer.dart';
import 'package:lanchat/domain/entities/message.dart';
import 'package:lanchat/domain/entities/peer.dart';
import 'package:lanchat/domain/entities/room.dart';
import 'package:lanchat/domain/repositories/chat_repository.dart';
import 'package:lanchat/domain/repositories/discovery_repository.dart';
import 'package:lanchat/domain/repositories/file_repository.dart';
import 'package:lanchat/domain/repositories/security_repository.dart';

/// Holds initialized core services once onboarding/bootstrap completes.
final class AppBootstrapState {
  const AppBootstrapState({
    required this.identity,
    required this.displayName,
    required this.avatarColor,
    required this.db,
    required this.securityRepository,
    required this.discoveryRepository,
    required this.chatRepository,
    required this.fileRepository,
    required this.meshTransport,
  });

  final LocalIdentity identity;
  final String displayName;
  final int avatarColor;
  final AppDatabase db;
  final SecurityRepositoryImpl securityRepository;
  final DiscoveryRepository discoveryRepository;
  final ChatRepository chatRepository;
  final FileRepository fileRepository;
  final MeshTransport meshTransport;
}

final keyStoreProvider = Provider<SecureKeyStore>((ref) => SecureKeyStore());
final cryptoEngineProvider = Provider<CryptoEngine>((ref) => CryptoEngine());

final bootstrapProvider =
    AsyncNotifierProvider<BootstrapNotifier, AppBootstrapState?>(
  BootstrapNotifier.new,
);

final class BootstrapNotifier extends AsyncNotifier<AppBootstrapState?> {
  static const MethodChannel _fgChannel =
      MethodChannel(AppConstants.foregroundChannel);

  @override
  Future<AppBootstrapState?> build() async {
    final keyStore = ref.read(keyStoreProvider);
    final profile = await keyStore.readProfile();
    if (profile == null) return null;
    return _initializeServices(name: profile.name, color: profile.color);
  }

  Future<void> completeOnboarding({
    required String displayName,
    required int avatarColor,
  }) async {
    state = const AsyncLoading();
    final keyStore = ref.read(keyStoreProvider);
    await keyStore.writeProfile(name: displayName.trim(), color: avatarColor);
    state = AsyncData(
      await _initializeServices(name: displayName.trim(), color: avatarColor),
    );
  }

  Future<AppBootstrapState> _initializeServices({
    required String name,
    required int color,
  }) async {
    final keyStore = ref.read(keyStoreProvider);
    final crypto = ref.read(cryptoEngineProvider);

    final dbKeyHex = await keyStore.getOrCreateDatabaseKeyHex();
    final db = await AppDatabase.openEncrypted(hexEncryptionKey: dbKeyHex);
    final senderKeys = SenderKeyStore(crypto);
    final security = SecurityRepositoryImpl(
      db: db,
      keyStore: keyStore,
      crypto: crypto,
      senderKeys: senderKeys,
    );
    final identity = await security.getOrCreateIdentity();

    final transport = MeshTransport();
    final port = await transport.startServer(localPeerId: identity.peerId);

    final discoveryService = DiscoveryService();
    final networkMonitor = NetworkMonitor();
    final discoveryRepo = DiscoveryRepositoryImpl(
      discoveryService: discoveryService,
      networkMonitor: networkMonitor,
      meshTransport: transport,
    );

    final chatRepo = ChatRepositoryImpl(
      db: db,
      transport: transport,
      cipher: security,
      localPeerId: identity.peerId,
      localDisplayName: name,
    );
    await chatRepo.ensurePublicLobby(identity.peerId);

    final fileService = FileStreamService(
      transport: transport,
      cipher: security,
      localPeerId: identity.peerId,
    );
    final fileRepo = FileRepositoryImpl(fileService);

    await discoveryRepo.startDiscovery(
      localPeerId: identity.peerId,
      displayName: name,
      avatarColor: color,
      fingerprint: identity.fingerprint,
      listenPort: port,
    );

    try {
      await _fgChannel.invokeMethod('start', {'peerCount': 0});
    } catch (_) {}

    ref.onDispose(() async {
      await chatRepo.dispose();
      await fileRepo.dispose();
      await discoveryRepo.dispose();
      await transport.dispose();
      await db.close();
    });

    return AppBootstrapState(
      identity: identity,
      displayName: name,
      avatarColor: color,
      db: db,
      securityRepository: security,
      discoveryRepository: discoveryRepo,
      chatRepository: chatRepo,
      fileRepository: fileRepo,
      meshTransport: transport,
    );
  }
}

final peersStreamProvider = StreamProvider<List<Peer>>((ref) {
  final boot = ref.watch(bootstrapProvider).valueOrNull;
  if (boot == null) return const Stream.empty();
  return boot.discoveryRepository.watchPeers();
});

final roomsStreamProvider = StreamProvider<List<Room>>((ref) {
  final boot = ref.watch(bootstrapProvider).valueOrNull;
  if (boot == null) return const Stream.empty();
  return boot.chatRepository.watchRooms();
});

final roomMessagesProvider =
    StreamProvider.family<List<ChatMessage>, String>((ref, roomId) {
  final boot = ref.watch(bootstrapProvider).valueOrNull;
  if (boot == null) return const Stream.empty();
  return boot.chatRepository.watchMessages(roomId);
});

final fileTransfersProvider =
    StreamProvider<Map<String, FileTransfer>>((ref) {
  final boot = ref.watch(bootstrapProvider).valueOrNull;
  if (boot == null) return const Stream.empty();
  return boot.fileRepository.watchTransfers();
});
