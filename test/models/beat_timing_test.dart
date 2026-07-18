import 'package:bubble_popper/src/models/beat_timing.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('Beat initializations', () {
    test('blank beat helper', () {
      final beat = BeatTiming.start();
      expect(beat.measure, 0);
      expect(beat.beat, 0);
      expect(beat.part, 0);
    });

    test('custom init', () {
      final beat = BeatTiming(measure: 3, beat: 2, part: 6);
      expect(beat.measure, 3);
      expect(beat.beat, 2);
      expect(beat.part, 6);
    });

    test('bad data', () => const Skip('no asserts yet'));

    test('match convenience method', () {
      final beat = BeatTiming(measure: 3, beat: 2, part: 6);
      expect(beat.match(const BeatMatcher(part: 6)), true);
    });

    test('convert to matcher', () {
      final matcher = BeatTiming(
        measure: 4,
        beat: 2,
        part: 7,
      ).asMatcher();
      expect(matcher.runtimeType, BeatMatcher);
      expect(matcher.measure, null);
      expect(matcher.beat, null);
      expect(matcher.part, 7);
    });
  });

  group('Beat Matching', () {
    final beat = BeatTiming(measure: 3, beat: 2, part: 6);

    test('exact part matching', () {
      expect(
          const BeatMatcher(
            part: 6,
          ).match(beat),
          true);
      expect(
          const BeatMatcher(
            part: 5,
          ).match(beat),
          false);
    });

    test('exact part and beat matching', () {
      expect(
          const BeatMatcher(
            part: 6,
            beat: 2,
          ).match(beat),
          true);
      expect(
          const BeatMatcher(
            part: 6,
            beat: 3,
          ).match(beat),
          false);
    });

    test('exact measure matching', () {
      expect(
          const BeatMatcher(
            measure: 3,
          ).match(beat),
          true);
      expect(
          const BeatMatcher(
            measure: 5,
          ).match(beat),
          false);
    });

    test('function measure matching', () {
      expect(
          BeatMatcher(
            measureCheck: (m) => m % 3 == 0,
          ).match(beat),
          true);
      expect(
          BeatMatcher(
            measureCheck: (m) => m % 2 == 0,
          ).match(beat),
          false);
    });

    test('varied matching options', () {
      expect(
          BeatMatcher(
            part: 6,
            beat: 2,
            measureCheck: (m) => m % 3 == 0,
          ).match(beat),
          true);
      expect(
          BeatMatcher(
            part: 6,
            beat: 2,
            measureCheck: (m) => m % 2 == 0,
          ).match(beat),
          false);
    });

    test('specific matcher has priority', () {
      expect(
          BeatMatcher(
            part: 6,
            partCheck: (p) => false,
          ).match(beat),
          true);
    });
  });
}
