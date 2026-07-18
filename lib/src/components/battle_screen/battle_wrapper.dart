import 'package:bubble_popper/src/models/battle_state.dart';
import 'package:bubble_popper/src/models/beat_stream.dart';
import 'package:bubble_popper/src/models/beat_timing.dart';
import 'package:flutter/material.dart';

class _BattleStateContainer extends InheritedWidget {
  const _BattleStateContainer({
    required super.child,
    required this.battleState,
  });

  final BattleWrapperState battleState;

  @override
  bool updateShouldNotify(_BattleStateContainer oldWidget) {
    return true;
  }
}

class BattleWrapper extends StatefulWidget {
  const BattleWrapper({
    super.key,
    required this.child,
    this.beatStream,
    required this.battleState,
  });
  final Widget child;
  final BeatStream? beatStream;
  final BattleState battleState;

  static BattleWrapperState of(BuildContext context) {
    return (context.dependOnInheritedWidgetOfExactType<_BattleStateContainer>()
            as _BattleStateContainer)
        .battleState;
  }

  @override
  State<BattleWrapper> createState() => BattleWrapperState();
}

class BattleWrapperState extends State<BattleWrapper> {
  Stream<BeatTiming>? stream;
  late BattleState state;

  @override
  void initState() {
    super.initState();
    stream = (widget.beatStream ?? BeatStream.defaultConfig).start();
    state = widget.battleState;
  }

  @override
  Widget build(BuildContext context) {
    return _BattleStateContainer(
      battleState: this,
      child: Center(
        child: widget.child,
      ),
    );
  }
}
