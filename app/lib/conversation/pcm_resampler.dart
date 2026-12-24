/// Changes the sample rate of 16-bit little-endian mono PCM as it streams in
/// chunks: Lina's live voice arrives at 24 kHz and the video face (Simli)
/// takes 16 kHz.  Linear interpolation, carried across chunk boundaries, so
/// there is no click where one chunk meets the next.
library;

import 'dart:typed_data';

class PcmResampler {
  PcmResampler({required this.from, required this.to})
    : assert(from > 0 && to > 0),
      _step = from / to;

  final int from;
  final int to;
  final double _step;

  /// A byte left over from a chunk of odd length.
  int? _oddByte;

  /// The last input sample of the previous chunk, and where the next output
  /// sample falls, counted from it.
  int? _previous;
  double _position = 0;

  /// The sample rate in a Live API mime type ("audio/pcm;rate=24000").
  static int? rateOf(String mimeType) {
    final m = RegExp(r'rate=(\d+)').firstMatch(mimeType);
    return m == null ? null : int.tryParse(m.group(1)!);
  }

  /// Converts the next chunk; returns the samples ready so far.
  Uint8List push(Uint8List bytes) {
    var data = bytes;
    final odd = _oddByte;
    if (odd != null) {
      data = Uint8List(bytes.length + 1)
        ..[0] = odd
        ..setRange(1, bytes.length + 1, bytes);
      _oddByte = null;
    }
    if (data.length.isOdd) {
      _oddByte = data.last;
      data = Uint8List.sublistView(data, 0, data.length - 1);
    }
    // Same rate: whole samples pass through unchanged.
    if (from == to) return Uint8List.fromList(data);
    final view = ByteData.sublistView(data);
    final input = <int>[
      ?_previous,
      for (var i = 0; i < data.length; i += 2) view.getInt16(i, Endian.little),
    ];
    if (input.isEmpty) return Uint8List(0);
    final out = <int>[];
    while (_position + 1 < input.length) {
      final i = _position.floor();
      final frac = _position - i;
      out.add((input[i] + (input[i + 1] - input[i]) * frac).round());
      _position += _step;
    }
    // The last sample starts the next chunk; positions count from it.
    _position -= input.length - 1;
    _previous = input.last;
    return _encode(out);
  }

  /// Forgets what is carried over (Lina was interrupted).
  void reset() {
    _oddByte = null;
    _previous = null;
    _position = 0;
  }

  static Uint8List _encode(List<int> samples) {
    final out = ByteData(samples.length * 2);
    for (var i = 0; i < samples.length; i++) {
      out.setInt16(i * 2, samples[i].clamp(-32768, 32767), Endian.little);
    }
    return out.buffer.asUint8List();
  }
}
