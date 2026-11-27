/// Network, protocol, cryptography, and transfer constants for LANChat.
abstract final class AppConstants {
  static const String appName = 'LANChat';
  static const int protocolVersion = 1;

  // Discovery
  static const String mdnsServiceType = '_lanchat._tcp';
  static const String udpMulticastAddress = '239.255.77.1';
  static const int udpMulticastPort = 45821;
  static const Duration udpBeaconInterval = Duration(seconds: 3);
  static const Duration peerStaleTimeout = Duration(seconds: 15);

  // Transport & Reliability
  static const int defaultWsPort = 45820;
  static const Duration heartbeatInterval = Duration(seconds: 5);
  static const Duration hostDeadTimeout = Duration(seconds: 15);
  static const Duration initialReconnectDelay = Duration(seconds: 1);
  static const Duration maxReconnectDelay = Duration(seconds: 30);

  // Protocol Hardening
  static const int maxFrameBytes = 512 * 1024; // 512 KiB
  static const int rateLimitBurst = 60;
  static const int rateLimitPerSecond = 20;
  static const int maxDisplayNameLength = 32;
  static const int maxMessageBytes = 64 * 1024; // 64 KiB plaintext

  // File Transfer
  static const int fileChunkSize = 256 * 1024; // 256 KiB
  static const int maxThumbnailBytes = 32 * 1024; // 32 KiB
  static const int maxFileBytes = 100 * 1024 * 1024; // 100 MiB

  // Public Lobby
  static const String publicLobbyRoomId = '000000000000000000000LOBBY';
  static const String publicLobbyName = 'LAN Lobby';

  // Native Platform Channels
  static const String multicastChannel = 'com.lanchat.app/multicast';
  static const String foregroundChannel = 'com.lanchat.app/foreground';
}
