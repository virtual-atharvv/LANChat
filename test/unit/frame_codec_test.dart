import 'dart:typed_data';
import 'package:fixnum/fixnum.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lanchat/core/constants/app_constants.dart';
import 'package:lanchat/core/errors/failures.dart';
import 'package:lanchat/data/protocol/frame_codec.dart';
import 'package:lanchat/data/protocol/lanchat_pb.dart';
import 'package:lanchat/data/protocol/rate_limiter.dart';

void main() {
  const codec = FrameCodec();

  group('FrameCodec', () {
    test('round-trips valid length-prefixed LanFrame', () {
      final frame = LanFrame()
        ..protocolVersion = AppConstants.protocolVersion
        ..type = FrameType.msg
        ..senderId = 'peer-001'
        ..lamportClock = Int64(42)
        ..payload = [1, 2, 3, 4];

      final bytes = codec.encode(frame);
      final decoded = codec.decode(bytes);
      expect(decoded.protocolVersion, AppConstants.protocolVersion);
      expect(decoded.type, FrameType.msg);
      expect(decoded.senderId, 'peer-001');
      expect(decoded.lamportClock.toInt(), 42);
      expect(decoded.payload, [1, 2, 3, 4]);
    });

    test('rejects unknown protocol version', () {
      final frame = LanFrame()
        ..protocolVersion = 99
        ..type = FrameType.msg
        ..senderId = 'peer-001';

      expect(() => codec.encode(frame), throwsA(isA<ProtocolFailure>()));
    });

    test('rejects oversized frame header', () {
      final bad = Uint8List(8);
      ByteData.sublistView(bad, 0, 4).setUint32(0, AppConstants.maxFrameBytes + 1);
      expect(() => codec.decode(bad), throwsA(isA<ProtocolFailure>()));
    });
  });

  group('PeerRateLimiter', () {
    test('allows burst then throttles excess frames', () {
      final limiter = PeerRateLimiter(burst: 3, refillPerSecond: 1);
      final t0 = DateTime(2026, 1, 1, 12, 0, 0);
      expect(limiter.allow('p1', now: t0), isTrue);
      expect(limiter.allow('p1', now: t0), isTrue);
      expect(limiter.allow('p1', now: t0), isTrue);
      expect(limiter.allow('p1', now: t0), isFalse);
      expect(limiter.allow('p1', now: t0.add(const Duration(seconds: 2))), isTrue);
    });
  });
}
