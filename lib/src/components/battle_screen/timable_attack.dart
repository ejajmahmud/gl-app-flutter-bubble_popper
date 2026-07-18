import 'dart:async';

import 'package:bubble_popper/src/components/battle_screen/battle_wrapper.dart';
import 'package:bubble_popper/src/config.dart';
import 'package:bubble_popper/src/models/battle_state.dart';
import 'package:bubble_popper/src/models/beat_timing.dart';
import 'package:flutter/material.dart';

enum AttackState {
  initial,
  warning,
  imminent,
  inactive,
}

class TimableAttack extends StatefulWidget {
  const TimableAttack({
    super.key,
    required this.identifier,
    required this.attackStart,
    this.attackDurationParts,
    this.attackRatePerPart,
    this.counterFunction,
    this.attackFunction,
    this.baseColor = Colors.blue,
    this.warningColor = Colors.yellow,
    this.imminentColor = Colors.red,
    this.attackShape,
  });

  final String identifier;
  final BeatMatcher attackStart;
  final int? attackDurationParts;
  final double? attackRatePerPart;
  final Color baseColor;
  final Color warningColor;
  final Color imminentColor;
  final Widget? attackShape;

  final void Function(int counterScore)? counterFunction;
  final void Function()? attackFunction;

  @override
  State<TimableAttack> createState() => _TimableAttackState();
}

class _TimableAttackState extends State<TimableAttack> {
  StreamSubscription<BeatTiming>? sub;
  var beat = BeatTiming(measure: 0, beat: 0, part: 0);

  double attackProgressCountdown = 0.0;
  AttackState attackState = AttackState.inactive;

  double countdownAmount() {
    if (widget.attackDurationParts != null) {
      return 1.0 / widget.attackDurationParts!;
    } else {
      return widget.attackRatePerPart ?? 0.1;
    }
  }

  void beatUpdate(BeatTiming event) {
    setState(
      () {
        beat = event;
        if (attackState != AttackState.inactive) {
          attackProgressCountdown -= countdownAmount();
          if (attackProgressCountdown <= 0) {
            attackState = AttackState.inactive;
            if (widget.attackFunction != null) {
              widget.attackFunction!();
            }
          } else if (attackProgressCountdown <= 0.25) {
            attackState = AttackState.imminent;
          } else if (attackProgressCountdown <= 0.5) {
            attackState = AttackState.warning;
          }
        }

        if (widget.attackStart.match(event)) {
          attackState = AttackState.initial;
          attackProgressCountdown = 1.0;
        }
      },
    );
  }

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    sub?.cancel();
    super.dispose();
  }

  Color currentColor() {
    switch (attackState) {
      case AttackState.initial:
        return widget.baseColor;
      case AttackState.warning:
        return widget.warningColor;
      case AttackState.imminent:
        return widget.imminentColor;
      case AttackState.inactive:
        return Colors.transparent;
    }
  }

  void setupStream(BuildContext context) {
    if (sub != null) {
      return;
    }
    final stream = BattleWrapper.of(context).stream;
    sub = stream?.listen(beatUpdate);
  }

  @override
  Widget build(BuildContext context) {
    final BattleState battleState = BattleWrapper.of(context).state;
    setupStream(context);
    return GestureDetector(
      onTap: () {
        if (attackState != AttackState.inactive) {
          final score = attackProgressCountdown;
          final damage = ((1.0 - score) * 20).toInt();

          setState(() {
            attackState = AttackState.inactive;
            attackProgressCountdown = 0;
          });
          battleState.hitEnemy(widget.identifier, damage);
          if (widget.counterFunction != null) {
            widget.counterFunction!(damage);
          }
        }
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: beatPartDuration * 2),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(25),
          color: currentColor(),
        ),
        child: widget.attackShape ??
            const SizedBox(
              height: 50,
              width: 50,
            ),
      ),
    );
  }
}
