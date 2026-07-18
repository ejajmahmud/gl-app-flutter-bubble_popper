import 'dart:math';

import 'package:bubble_popper/src/components/battle_screen/enemy_on_field.dart';
import 'package:bubble_popper/src/models/battle_state.dart';
import 'package:bubble_popper/src/models/enemy.dart';
import 'package:flutter/material.dart';

class Enemies extends StatefulWidget {
  const Enemies({
    super.key,
    required this.battleState,
    required this.updateCallback,
  });
  final BattleState battleState;
  final void Function(int updateAmount) updateCallback;

  @override
  State<Enemies> createState() => _EnemiesState();
}

class _EnemiesState extends State<Enemies> {
  @override
  Widget build(BuildContext context) {
    // we expect # of enemies to be between 1 and 5,
    // so they can be shown on up to two rows of up to 3 enemies

    final int rowCutoff = widget.battleState.enemiesActive.length == 4 ? 2 : 3;
    final int max = min(widget.battleState.enemiesActive.length, rowCutoff);
    return Column(
      children: [
        _EnemyRow(
          enemies: widget.battleState.enemiesActive.sublist(0, max),
          updateCallback: widget.updateCallback,
        ),
        if (widget.battleState.enemiesActive.length > 3)
          _EnemyRow(
            enemies: widget.battleState.enemiesActive.sublist(rowCutoff),
            updateCallback: widget.updateCallback,
          ),
      ],
    );
  }
}

class _EnemyRow extends StatelessWidget {
  const _EnemyRow({
    required this.enemies,
    required this.updateCallback,
  });
  final List<Enemy> enemies;
  final void Function(int updateAmount) updateCallback;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Spacer(
          flex: 1,
        ),
        ...enemies.map(
          (e) {
            return EnemyOnField(
              enemy: e,
              updateCallback: updateCallback,
            );
          },
        ).expand((element) => [
              element,
              const Spacer(
                flex: 1,
              )
            ]),
      ],
    );
  }
}
