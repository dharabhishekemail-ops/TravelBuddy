/// WP-28: Lina's 24 kHz voice converted to the face's 16 kHz, in chunks.
library;

import 'dart:math';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:travelbuddy/conversation/pcm_resampler.dart';

Uint8List pcm(List<int> samples) {
  final b = ByteData(samples.length * 2);
  for (var i = 0; i < samples.length; i++) {
    b.setInt16(i * 2, samples[i], Endian.little);
  }
  return b.buffer.asUint8List();
}

List<int> samplesOf(Uint8List bytes) {
  final b = ByteData.sublistView(bytes);
  return [
    for (var i = 0; i + 1 < bytes.length; i += 2) b.getInt16(i, Endian.little),
  ];
}

void main() {
  test('the rate is read from the Live API mime type', () {
    expect(PcmResampler.rateOf('audio/pcm;rate=24000'), 24000);
    expect(PcmResampler.rateOf('audio/pcm'), isNull);
  });

  test(
    '24 kHz to 16 kHz: two samples out for three in, values interpolated',
    () {
      final r = PcmResampler(from: 24000, to: 16000);
      // A straight ramp stays a straight ramp.
      final out = samplesOf(r.push(pcm([0, 30, 60, 90, 120, 150, 180])));
      expect(out, [0, 45, 90, 135]);
    },
  );

  test('chunks join without a gap: the same result as one piece', () {
    final rnd = Random(7);
    final all = [for (var i = 0; i < 4801; i++) rnd.nextInt(20000) - 10000];
    final whole = samplesOf(
      PcmResampler(from: 24000, to: 16000).push(pcm(all)),
    );
    final r = PcmResampler(from: 24000, to: 16000);
    final bytes = pcm(all);
    final pieces = <int>[];
    // Uneven chunk sizes, some odd, splitting samples between chunks.
    var at = 0;
    for (final size in [1, 2, 3, 777, 1000, 5, 2000, 999]) {
      final end = min(at + size, bytes.length);
      pieces.addAll(samplesOf(r.push(Uint8List.sublistView(bytes, at, end))));
      at = end;
    }
    pieces.addAll(samplesOf(r.push(Uint8List.sublistView(bytes, at))));
    expect(pieces, whole);
    // 0.2 s at 24 kHz (4,800 samples, plus one to interpolate the last) is 3,200 at 16 kHz.
    expect(whole.length, 3200);
  });

  test(
    'loud samples stay in range; same rate passes through; reset forgets',
    () {
      final r = PcmResampler(from: 24000, to: 16000);
      expect(
        samplesOf(r.push(pcm([32767, 32767, -32768, -32768])))
            .every((s) => s.abs() <= 32768),
        isTrue,
      );
      r.reset();
      expect(samplesOf(r.push(pcm([10, 20, 30]))), [10, 25]);
      final same = PcmResampler(from: 16000, to: 16000);
      expect(samplesOf(same.push(pcm([1, 2, 3]))), [1, 2, 3]);
      expect(same.push(Uint8List(0)), isEmpty);
      expect(PcmResampler(from: 24000, to: 16000).push(Uint8List(1)), isEmpty);
    },
  );
}
