/// Deterministic host/relay election for serverless mesh failover.
///
/// When the active host misses heartbeats beyond [AppConstants.hostDeadTimeout],
/// every surviving peer runs the exact same pure function over the active
/// member IDs and selects the lexicographically lowest `peerId`.
final class HostElection {
  const HostElection();

  /// Returns the elected `peerId`, or `null` if [activePeerIds] is empty.
  String? electHost(Iterable<String> activePeerIds) {
    String? winner;
    for (final id in activePeerIds) {
      if (id.isEmpty) continue;
      if (winner == null || id.compareTo(winner) < 0) {
        winner = id;
      }
    }
    return winner;
  }

  /// Returns `true` if [localPeerId] should promote itself to relay host.
  bool shouldPromoteSelf({
    required String localPeerId,
    required Iterable<String> activePeerIds,
  }) {
    final elected = electHost(activePeerIds);
    return elected != null && elected == localPeerId;
  }
}
