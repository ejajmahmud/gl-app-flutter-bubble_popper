import 'package:bubble_popper/src/models/battle_state.dart';
import 'package:flutter/material.dart';

class BattleResultsScreen extends StatelessWidget {
  const BattleResultsScreen({
    super.key,
    required this.battleState, // actually probably want some summary object instead?
  });

  final BattleState battleState;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Center(
          child: Text('You won!'),
        ),
        ElevatedButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Continue'),
        ),
      ],
    );
  }
}
