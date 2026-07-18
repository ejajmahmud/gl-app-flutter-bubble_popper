import 'dart:async';

import 'package:bubble_popper/src/components/battle_screen/battle_wrapper.dart';
import 'package:bubble_popper/src/config.dart';
import 'package:bubble_popper/src/models/beat_timing.dart';
import 'package:flutter/material.dart';

class TimingHelper extends StatefulWidget {
  const TimingHelper({
    super.key,
  });

  @override
  State<TimingHelper> createState() => _TimingHelperState();
}

const _animationMs = beatDuration ~/ (partsPerBeat * 1.3);

class _TimingHelperState extends State<TimingHelper> {
  StreamSubscription<BeatTiming>? sub;
  var beat = BeatTiming(measure: 0, beat: 0, part: 0);

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    sub?.cancel();
    super.dispose();
  }

  void setupStream(BuildContext context) {
    if (sub != null) {
      return;
    }
    final stream = BattleWrapper.of(context).stream;
    sub = stream?.listen((event) {
      setState(() {
        beat = event;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    setupStream(context);
    final height = (6 - beat.part).abs() * 10.0;
    return Stack(
      children: [
        SizedBox(
          height: 60,
          width: 30,
          child: Container(
            color: Colors.grey,
          ),
        ),
        AnimatedPositioned(
          duration: const Duration(milliseconds: _animationMs),
          bottom: height,
          child: SizedBox(
            height: 5,
            width: 30,
            child: Container(
              color: Colors.blue,
            ),
          ),
        ),
      ],
    );
  }
}
