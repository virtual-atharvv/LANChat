/// Typed failure hierarchy for domain and data layers.
sealed class Failure implements Exception {
  const Failure(this.message, [this.cause]);

  final String message;
  final Object? cause;

  @override
  String toString() => '$runtimeType: $message';
}

final class CryptoFailure extends Failure {
  const CryptoFailure(super.message, [super.cause]);
}

final class ProtocolFailure extends Failure {
  const ProtocolFailure(super.message, [super.cause]);
}

final class TransportFailure extends Failure {
  const TransportFailure(super.message, [super.cause]);
}

final class DiscoveryFailure extends Failure {
  const DiscoveryFailure(super.message, [super.cause]);
}

final class StorageFailure extends Failure {
  const StorageFailure(super.message, [super.cause]);
}

final class ValidationFailure extends Failure {
  const ValidationFailure(super.message, [super.cause]);
}

final class PeerKeyChangedFailure extends Failure {
  const PeerKeyChangedFailure({
    required this.peerId,
    required this.expectedFingerprint,
    required this.actualFingerprint,
  }) : super('Identity key changed for peer $peerId');

  final String peerId;
  final String expectedFingerprint;
  final String actualFingerprint;
}
