import 'package:bubble_popper/src/components/battle_screen/entity_frame.dart';
import 'package:bubble_popper/src/components/battle_screen/timable_attack.dart';
import 'package:bubble_popper/src/models/wave.dart';
import 'package:flutter/material.dart';
import 'package:just_audio/just_audio.dart';

class UpcomingWave extends StatefulWidget {
  const UpcomingWave({
    super.key,
    required this.enemy,
    required this.updateCallback,
  });
  final Wave enemy;
  final void Function(int updateAmount) updateCallback;

  @override
  State<UpcomingWave> createState() => _UpcomingWaveState();
}

class _UpcomingWaveState extends State<UpcomingWave> {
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
      height: 40,
      width: 300,
      child: Stack(
        children: [
          EntityFrame(
            identifier: widget.enemy.identifier,
            spriteFile: widget.enemy.spriteSheetFile,
            height: 40,
            width: 300,
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: widget.enemy.attackPattern == null
                ? Container()
                : TimableAttack(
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
                      // if (score > widget.enemy.def) {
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
