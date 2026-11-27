import 'dart:typed_data';

enum TrustStatus {
  unverified,
  verified,
  keyChanged,
}

enum DiscoverySource {
  mdns,
  udpMulticast,
  manualOrQr,
  relay,
}

/// Immutable representation of a peer on the local network.
final class Peer {
  const Peer({
    required this.peerId,
    required this.displayName,
    required this.avatarColor,
    required this.ed25519PublicKey,
    required this.fingerprint,
    required this.ipAddress,
    required this.port,
    required this.isOnline,
    required this.isHost,
    required this.hostEpoch,
    required this.lastSeenAt,
    required this.discoverySource,
    this.trustStatus = TrustStatus.unverified,
    this.rttMs,
  });

  final String peerId;
  final String displayName;
  final int avatarColor;
  final Uint8List ed25519PublicKey;
  final String fingerprint;
  final String ipAddress;
  final int port;
  final bool isOnline;
  final bool isHost;
  final int hostEpoch;
  final DateTime lastSeenAt;
  final DiscoverySource discoverySource;
  final TrustStatus trustStatus;
  final int? rttMs;

  Peer copyWith({
    String? displayName,
    int? avatarColor,
    Uint8List? ed25519PublicKey,
    String? fingerprint,
    String? ipAddress,
    int? port,
    bool? isOnline,
    bool? isHost,
    int? hostEpoch,
    DateTime? lastSeenAt,
    DiscoverySource? discoverySource,
    TrustStatus? trustStatus,
    int? rttMs,
  }) {
    return Peer(
      peerId: peerId,
      displayName: displayName ?? this.displayName,
      avatarColor: avatarColor ?? this.avatarColor,
      ed25519PublicKey: ed25519PublicKey ?? this.ed25519PublicKey,
      fingerprint: fingerprint ?? this.fingerprint,
      ipAddress: ipAddress ?? this.ipAddress,
      port: port ?? this.port,
      isOnline: isOnline ?? this.isOnline,
      isHost: isHost ?? this.isHost,
      hostEpoch: hostEpoch ?? this.hostEpoch,
      lastSeenAt: lastSeenAt ?? this.lastSeenAt,
      discoverySource: discoverySource ?? this.discoverySource,
      trustStatus: trustStatus ?? this.trustStatus,
      rttMs: rttMs ?? this.rttMs,
    );
  }

  /// Generates a deep-link URI suitable for QR code sharing.
  String toJoinUri() {
    return Uri(
      scheme: 'lanchat',
      host: 'join',
      queryParameters: {
        'ip': ipAddress,
        'port': port.toString(),
        'id': peerId,
        'fp': fingerprint,
        'name': displayName,
      },
    ).toString();
  }
}
