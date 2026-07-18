import 'package:bubble_popper/src/components/battle_screen/entity_frame.dart';
import 'package:bubble_popper/src/components/battle_screen/timable_attack.dart';
import 'package:bubble_popper/src/models/enemy.dart';
import 'package:flutter/material.dart';
import 'package:just_audio/just_audio.dart';

class EnemyOnField extends StatefulWidget {
  const EnemyOnField({
    super.key,
    required this.enemy,
    required this.updateCallback,
  });
  final Enemy enemy;
  final void Function(int updateAmount) updateCallback;

  @override
  State<EnemyOnField> createState() => _EnemyOnFieldState();
}

class _EnemyOnFieldState extends State<EnemyOnField> {
  void playNoise(String file) async {
    final hitNoisePlayer = AudioPlayer();
    await hitNoisePlayer.setAsset(file);
    await hitNoisePlayer.play();
    hitNoisePlayer.stop();
  }

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 90,
      width: 100,
      child: Stack(
        children: [
          EntityFrame(
            identifier: widget.enemy.identifier,
            spriteFile: widget.enemy.spriteSheetFile,
            enemyState: widget.enemy.currentStatus,
          ),
          Align(
            alignment: Alignment.bottomLeft,
            child: SizedBox(
              height: 10,
              width: 70 * widget.enemy.percentHp,
              child: Container(
                  color: widget.enemy.currentStatus == EnemyState.injured
                      ? Colors.orange
                      : Colors.green),
            ),
          ),
          if (!(widget.enemy.currentStatus == EnemyState.dead) && widget.enemy.attackPattern != null)
            Align(
              alignment: Alignment.bottomCenter,
              child: TimableAttack(
                identifier: widget.enemy.identifier,
                attackStart: widget.enemy.attackPattern!.attackStart,
                attackDurationParts:
                    widget.enemy.attackPattern!.attackDurationParts,
                attackFunction: () {
                  playNoise(widget.enemy.attackSoundFile);
                  widget.updateCallback(-widget.enemy.stats.str);
                },
                counterFunction: (int score) {
                  playNoise(widget.enemy.blockSoundFile);
                  widget.updateCallback(score);
                  // if (score > widget.enemy.stats.def) {
                  //   // adjust enemy's current hp
                  // }
                },
              ),
            )
        ],
      ),
    );
  }
}
