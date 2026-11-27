import 'dart:collection';
import 'package:lanchat/core/constants/app_constants.dart';

/// Per-peer token-bucket rate limiter to mitigate LAN flood / DoS attacks.
final class PeerRateLimiter {
  PeerRateLimiter({
    this.burst = AppConstants.rateLimitBurst,
    this.refillPerSecond = AppConstants.rateLimitPerSecond,
  });

  final int burst;
  final int refillPerSecond;
  final Map<String, _Bucket> _buckets = HashMap<String, _Bucket>();

  /// Returns `true` if [peerId] is allowed to send another frame right now.
  bool allow(String peerId, {DateTime? now}) {
    final ts = (now ?? DateTime.now()).millisecondsSinceEpoch;
    final bucket = _buckets.putIfAbsent(
      peerId,
      () => _Bucket(tokens: burst.toDouble(), lastRefillMs: ts),
    );

    final elapsedSec = (ts - bucket.lastRefillMs) / 1000.0;
    if (elapsedSec > 0) {
      bucket.tokens = (bucket.tokens + elapsedSec * refillPerSecond)
          .clamp(0.0, burst.toDouble());
      bucket.lastRefillMs = ts;
    }

    if (bucket.tokens >= 1.0) {
      bucket.tokens -= 1.0;
      return true;
    }
    return false;
  }

  void removePeer(String peerId) => _buckets.remove(peerId);

  void clear() => _buckets.clear();
}

final class _Bucket {
  _Bucket({required this.tokens, required this.lastRefillMs});
  double tokens;
  int lastRefillMs;
}
