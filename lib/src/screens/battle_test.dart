import 'dart:async';

import 'package:bubble_popper/src/components/battle_screen/enemies.dart';
import 'package:bubble_popper/src/components/battle_screen/battle_wrapper.dart';
import 'package:bubble_popper/src/components/battle_screen/timing_helper.dart';
import 'package:bubble_popper/src/components/battle_screen/waves.dart';
import 'package:bubble_popper/src/models/battle_state.dart';
import 'package:bubble_popper/src/models/beat_timing.dart';

import 'package:bubble_popper/src/models/enemy.dart';
import 'package:bubble_popper/src/screens/battle_results_screen.dart';
import 'package:flutter/material.dart';

class BattleTest extends StatelessWidget {
  const BattleTest({super.key});

  @override
  Widget build(BuildContext context) {
    final BattleState battleState = BattleState();
    battleState.enemiesActive = [
      EnemyList.blueSlime1,
      EnemyList.blueSlime2,
    ];
    battleState.upcomingWaves = [
      EnemyWaves.slimes,
    ];
    battleState.setup();
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: const Text('Battle Test'),
      ),
      body: BattleWrapper(
        key: const Key('test-battle'),
        battleState: battleState,
        child: const _HardcodedBattle(),
      ),
    );
  }
}

class _HardcodedBattle extends StatefulWidget {
  const _HardcodedBattle();

  @override
  State<_HardcodedBattle> createState() => _HardcodedBattleState();
}

class _HardcodedBattleState extends State<_HardcodedBattle> {
  BeatTiming _beat = BeatTiming.start();
  StreamSubscription<BeatTiming>? sub;
  BattleState? battleState;

  int lastScore = 0;
  int damageGiven = 0;
  int damageTaken = 0;
  bool battleEnded = false;

  void setupStream(BuildContext context) {
    if (sub != null) {
      return;
    }
    final wrapper = BattleWrapper.of(context);
    battleState = wrapper.state;
    final stream = wrapper.stream;
    sub = stream?.listen((event) {
      setState(() {
        _beat = event;
        if (_beat.beat == 0) {
          // do measure stuff
          if (battleState?.triggerNextWave ?? false) {
            battleState?.nextWave();
          }
        }
      });
    });
  }

  void handleButtonPress(int score) {
    setState(() {
      lastScore = score;
      if (score > 0) {
        damageGiven = damageGiven + score;
      } else {
        damageTaken = damageTaken - score;
      }
    });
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

  void finishBattle(BuildContext context) async {
    if (battleEnded) {
      return;
    }
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => Scaffold(
          body: Center(
            child: BattleResultsScreen(battleState: battleState!),
          ),
        ),
      ),
    );
    battleEnded = true;
  }

  @override
  Widget build(BuildContext context) {
    setupStream(context);
    if (!(battleState?.inProgress ?? true)) {
      Future.microtask(() => finishBattle(context));

      return Container();
    }
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: <Widget>[
        Flexible(
          flex: 2,
          child: Waves(
            waves: battleState!.upcomingWaves,
            updateCallback: handleButtonPress,
          ),
        ),
        Flexible(
          flex: 6,
          child: Enemies(
            battleState: battleState!,
            updateCallback: handleButtonPress,
          ),
        ),
        Flexible(
          flex: 3,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Column(
                children: [
                  const Text('stats'),
                  Text(
                      'current beat: ${_beat.measure}:${_beat.beat}.${_beat.part}'),
                  Text('last hit: $lastScore'),
                  Text('damage given vs taken: $damageGiven - $damageTaken'),
                ],
              ),
              const TimingHelper(),
              FloatingActionButton(
                child: const Text('End Battle Test'),
                onPressed: () {
                  Navigator.pop(context);
                },
              ),
            ],
          ),
        ),
      ],
    );
  }
}
