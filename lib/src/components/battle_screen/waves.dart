import 'package:bubble_popper/src/components/battle_screen/upcoming_wave.dart';
import 'package:bubble_popper/src/models/enemy.dart';
import 'package:bubble_popper/src/models/wave.dart';
import 'package:flutter/material.dart';

class Waves extends StatefulWidget {
  const Waves({
    super.key,
    required this.waves,
    required this.updateCallback,
  });
  final List<Wave> waves;
  final void Function(int updateAmount) updateCallback;

  @override
  State<Waves> createState() => _WavesState();
}

class _WavesState extends State<Waves> {
  Wave nextWave() {
    if (widget.waves.isNotEmpty) {
      return widget.waves.first;
    } else {
      return EnemyWaves.empty;
    }
  }

  List<Wave> otherWaves() {
    if (widget.waves.length > 1) {
      return widget.waves.sublist(1);
    } else {
      return [];
    }
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Flexible(
          flex: 2,
          child: Container(),
        ),
        Flexible(
          flex: 9,
          child: UpcomingWave(
            enemy: nextWave(),
            updateCallback: widget.updateCallback,
          ),
        ),
        Flexible(
          flex: 2,
          child: Padding(
            padding: const EdgeInsets.all(10),
            child: Text("(+${otherWaves().length} more waves)"),
          ),
        )
      ],
    );
  }
}
