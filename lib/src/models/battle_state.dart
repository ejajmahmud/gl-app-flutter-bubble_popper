// this is a holding object for enemies, and eventually party/quest conditions

import 'package:bubble_popper/src/models/enemy.dart';
import 'package:bubble_popper/src/models/wave.dart';
import 'package:flutter/foundation.dart';

enum BattleLoadingState { initialized, ready, waiting, over }

class BattleState extends ChangeNotifier {
  BattleLoadingState loading = BattleLoadingState.initialized;

  bool get inProgress => loading != BattleLoadingState.over;
  bool get ready => loading == BattleLoadingState.ready;
  bool get triggerNextWave => loading == BattleLoadingState.waiting;

  List<Enemy> enemiesActive = [];
  List<Wave> upcomingWaves = [];
  Map<String, Enemy> targets = {};
  // party members
  // quest stuff
  // reward tracking

  void setup() {
    for (var element in enemiesActive) {
      targets[element.identifier] = element;
    }

    for (var element in upcomingWaves) {
      targets[element.identifier] = element;
    }
    loading = BattleLoadingState.ready;
  }

  void _checkWin() {
    final anyLive = enemiesActive.where((element) => element.percentHp > 0);
    if (anyLive.isEmpty) {
      if (upcomingWaves.isNotEmpty) {
        loading = BattleLoadingState.waiting;
      } else {
        loading = BattleLoadingState.over;
      }
    }
  }

  void hitEnemy(String identifier, int amount) {
    final enemy = targets[identifier];
    enemy?.getHit(
        amount); // should probably complain somewhere if we can't find it though
    _checkWin();
    notifyListeners();
  }

  // bool get isComplete => enemiesActive.isEmpty && upcomingWaves.isEmpty;

  void nextWave() {
    if (upcomingWaves.isNotEmpty) {
      final wave = upcomingWaves.removeAt(0);
      enemiesActive = wave.toEnemies();
      // needed because we're passing constant enemies around to reuse
      for (var element in enemiesActive) {
        element.reset();
      }
      loading = BattleLoadingState.ready;
    }
  }

  // void removeDead() {
  //   // to clear out dead enemies and waves
  // }
}
