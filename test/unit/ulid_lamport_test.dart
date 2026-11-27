import 'package:flutter_test/flutter_test.dart';
import 'package:lanchat/core/utils/lamport_clock.dart';
import 'package:lanchat/core/utils/ulid.dart';

void main() {
  group('UlidGenerator', () {
    test('generates valid 26-char Crockford Base32 ULIDs monotonically', () {
      final generated = <String>[];
      for (var i = 0; i < 500; i++) {
        final id = UlidGenerator.next();
        expect(UlidGenerator.isValid(id), isTrue);
        if (generated.isNotEmpty) {
          expect(id.compareTo(generated.last) > 0, isTrue);
        }
        generated.add(id);
      }
    });
  });

  group('LamportClock', () {
    test('ticks and witnesses remote timestamps monotonically', () {
      final clock = LamportClock();
      expect(clock.current, 0);
      expect(clock.tick(), 1);
      expect(clock.witness(10), 11);
      expect(clock.witness(3), 12);
    });
  });
}
