import 'package:bubble_popper/src/config.dart';
import 'package:bubble_popper/src/models/beat_timing.dart';

class BeatStream {
  const BeatStream({
    required this.partCount,
    required this.partDuration,
    required this.beatCount,
  });
  final int partDuration;
  final int partCount;
  final int beatCount;

  static BeatStream get defaultConfig {
    return const BeatStream(
      partCount: partsPerBeat,
      partDuration: beatPartDuration,
      beatCount: beatsPerMeasure,
    );
  }

  static Stream<BeatTiming> defaultStream() {
    return defaultConfig.start();
  }

  Stream<BeatTiming> start() {
    return Stream<BeatTiming>.periodic(
      Duration(milliseconds: partDuration),
      (count) => BeatTiming(
        measure: count ~/ (partCount * beatCount),
        beat: (count ~/ partCount) % beatCount,
        part: count % partCount,
      ),
    ).asBroadcastStream();
  }
}
