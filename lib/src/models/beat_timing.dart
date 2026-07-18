class BeatTiming {
  BeatTiming({
    required this.measure,
    required this.beat,
    required this.part,
  });
  final int measure;
  final int beat;
  final int part;

  factory BeatTiming.start() {
    return BeatTiming(measure: 0, beat: 0, part: 0);
  }

  bool match(BeatMatcher matcher) {
    return matcher.match(this);
  }

  BeatMatcher asMatcher({
    bool includeMeasure = false,
    bool includeBeat = false,
    bool includePart = true,
  }) {
    return BeatMatcher(
      measure: includeMeasure ? measure : null,
      beat: includeBeat ? beat : null,
      part: includePart ? part : null,
    );
  }
}

class BeatMatcher {
  const BeatMatcher({
    this.measure,
    this.beat,
    this.part,
    this.measureCheck,
    this.beatCheck,
    this.partCheck,
  });

  final int? measure;
  final int? beat;
  final int? part;
  final bool Function(int m)? measureCheck;
  final bool Function(int b)? beatCheck;
  final bool Function(int p)? partCheck;

  bool match(BeatTiming other) {
    return _measureMatch(other) && _beatMatch(other) && _partMatch(other);
  }

  bool _measureMatch(BeatTiming other) {
    if (measure != null) {
      return measure == other.measure;
    } else if (measureCheck != null) {
      return measureCheck!(other.measure);
    } else {
      return true;
    }
  }

  bool _beatMatch(BeatTiming other) {
    if (beat != null) {
      return beat == other.beat;
    } else if (beatCheck != null) {
      return beatCheck!(other.beat);
    } else {
      return true;
    }
  }

  bool _partMatch(BeatTiming other) {
    if (part != null) {
      return part == other.part;
    } else if (partCheck != null) {
      return partCheck!(other.part);
    } else {
      return true;
    }
  }
}
