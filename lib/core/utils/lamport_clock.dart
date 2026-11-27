import 'dart:math';

/// Logical Lamport clock for causal ordering across offline/partitioned peers.
final class LamportClock {
  LamportClock([int initial = 0]) : _value = initial < 0 ? 0 : initial;

  int _value;

  /// Current logical timestamp without advancing.
  int get current => _value;

  /// Advances the clock for a local send event and returns the new timestamp.
  int tick() {
    _value += 1;
    return _value;
  }

  /// Merges a received remote timestamp and returns the new local timestamp.
  int witness(int remoteTimestamp) {
    _value = max(_value, remoteTimestamp) + 1;
    return _value;
  }
}
