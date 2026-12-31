/// Lina's voice starts after a quarter-second buffer and then plays without
/// gaps (31-Dec-2026: "voice is lagging and delayed and choppy").
library;

import 'dart:typed_data';

import 'package:fake_async/fake_async.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:travelbuddy/conversation/voice_buffer.dart';

Uint8List ms(int n) => Uint8List(n * 48); // 24 kHz, 16-bit mono

void main() {
  test('holds the start until a quarter second has come, then flows', () {
    fakeAsync((time) {
      final out = <int>[];
      final b = VoiceBuffer(out: (p) => out.add(p.length));
      expect(b.startDelay, const Duration(milliseconds: 240));
      b.push(ms(100));
      b.push(ms(100));
      expect(out, isEmpty, reason: 'still buffering');
      b.push(ms(100)); // 300 ms held: enough
      expect(out, [ms(300).length]);
      expect(b.flowing, isTrue);
      expect(b.startDelay, Duration.zero);
      b.push(ms(40));
      expect(out.last, ms(40).length, reason: 'then straight through');
      time.elapse(const Duration(seconds: 1));
      expect(out, hasLength(2));
    });
  });

  test('a slow start plays after the buffer time anyway', () {
    fakeAsync((time) {
      final out = <int>[];
      final b = VoiceBuffer(out: (p) => out.add(p.length));
      b.push(ms(60));
      time.elapse(const Duration(milliseconds: 200));
      expect(out, isEmpty);
      time.elapse(const Duration(milliseconds: 50));
      expect(out, [ms(60).length]);
      expect(b.flowing, isTrue);
    });
  });

  test(
    'a short answer plays when it is complete; each answer buffers again',
    () {
      fakeAsync((time) {
        final out = <int>[];
        final b = VoiceBuffer(out: (p) => out.add(p.length));
        b.push(ms(80));
        b
          ..flush()
          ..reset();
        expect(out, [ms(80).length]);
        expect(b.flowing, isFalse);
        b.push(ms(80));
        expect(out, hasLength(1), reason: 'the next answer buffers');
        // Interrupted: what is held is dropped.
        b.reset();
        time.elapse(const Duration(seconds: 1));
        expect(out, hasLength(1));
        b.push(Uint8List(0));
        expect(out, hasLength(1));
      });
    },
  );
}
