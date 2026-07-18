import 'package:bubble_popper/src/models/enemy.dart';
import 'package:flutter/material.dart';


class EntityFrame extends StatelessWidget {
  const EntityFrame({
    super.key,
    required this.identifier,
    required this.spriteFile,
    this.enemyState = EnemyState.healthy,
    this.height = 70,
    this.width = 100,
  });
  final String identifier;
  final String spriteFile;
  final double height;
  final double width;
  // just using image alignment, if we layout the sheets properly,
  // we can fit 9 sprite states in!
  final EnemyState enemyState; // later

  Alignment get alignmentNeeded {
    switch (enemyState) {
      case EnemyState.healthy:
        return Alignment.topLeft;
      case EnemyState.injured:
        return Alignment.centerLeft;
      case EnemyState.dead:
        return Alignment.bottomLeft;
      default:
        return Alignment.topLeft;
    }
  }

  @override
  Widget build(BuildContext context) {
    final singleImage = spriteFile.contains('_wave.png');
    return SizedBox(
      width: width,
      height: height,
      child: Image.asset(
        spriteFile,
        width: width,
        height: height,
        fit: singleImage
            ? BoxFit.contain
            : BoxFit.fitWidth, // when we allow > 3 sprites, set 'none'
        alignment: singleImage ? Alignment.center : alignmentNeeded,
      ),
    );
  }
}
