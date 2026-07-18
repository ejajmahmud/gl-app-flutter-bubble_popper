import 'package:bubble_popper/src/models/enemy.dart';

class Wave extends Enemy {
  Wave({
    required super.identifier,
    required super.attackSoundFile,
    required super.blockSoundFile,
    required super.spriteSheetFile,
    required super.stats,
    super.attackPattern,
    required this.composedEnemies,
  });

  final List<Enemy> composedEnemies;

  List<Enemy> toEnemies() {
    // actually want to generate the list with some damaged or dead, based on hp
    return composedEnemies;
  }
}
