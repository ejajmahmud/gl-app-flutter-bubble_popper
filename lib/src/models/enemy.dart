import 'package:bubble_popper/src/config.dart';
import 'package:bubble_popper/src/models/beat_timing.dart';
import 'package:bubble_popper/src/models/entity_statistics.dart';
import 'package:bubble_popper/src/models/wave.dart';

enum EnemyState { healthy, injured, dead }

class Enemy {
  Enemy({
    required this.identifier,
    required this.attackSoundFile,
    required this.blockSoundFile,
    required this.spriteSheetFile,
    required this.stats,
    this.attackPattern,
  }) : currentState = EntityStatistics.from(stats);

  final String identifier;
  final String attackSoundFile;
  final String blockSoundFile;
  final String spriteSheetFile;
  final EntityStatistics stats;
  final EntityStatistics currentState;
  final EnemyAttackPattern? attackPattern;

  // String get identifier => stats.identifier;
  int get maxHp => stats.hp;
  int get currentHp => currentState.hp;
  int get def => stats.def;
  int get str => stats.str;

  double get percentHp {
    if (maxHp <= 0 || currentHp <= 0) {
      return 0.0;
    }

    return currentHp.toDouble() / maxHp.toDouble();
  }

  EnemyState get currentStatus {
    final x = percentHp;
    if (x <= 0) {
      return EnemyState.dead;
    } else if (x < 0.5) {
      return EnemyState.injured;
    } else {
      return EnemyState.healthy;
    }
  }

  void getHit(int amount) {
    // we'll worry about defense and such later
    currentState.setHp(currentHp - amount);
  }

  void reset() {
    currentState.setHp(maxHp);
  }
}

class EnemyAttackPattern {
  const EnemyAttackPattern(this.attackStart, this.attackDurationParts);

  final BeatMatcher attackStart;
  final int attackDurationParts;
}

// these are placeholder data while I test things out, real enemies/waves
// will be composed from bits as needed
class EnemyList {
  static var blueSlime1 = Enemy(
    identifier: 'slime1',
    attackPattern: const EnemyAttackPattern(
      BeatMatcher(
        part: 1,
      ),
      10,
    ),
    stats: EntityStatistics(
      hp: 20,
      def: 0,
      str: 3,
    ),
    attackSoundFile: 'assets/sound_effects/hit.wav',
    blockSoundFile: 'assets/sound_effects/boop.wav',
    spriteSheetFile: 'assets/sprites/slime.png',
  );

  static var blueSlime2 = Enemy(
    identifier: 'slime2',
    attackPattern: const EnemyAttackPattern(
      BeatMatcher(
        part: 7,
      ),
      10,
    ),
    stats: EntityStatistics(
      hp: 20,
      def: 0,
      str: 3,
    ),
    attackSoundFile: 'assets/sound_effects/hit.wav',
    blockSoundFile: 'assets/sound_effects/boop.wav',
    spriteSheetFile: 'assets/sprites/slime.png',
  );
}

class EnemyWaves {
  static var empty = Wave(
    identifier: 'nullwave',
    attackPattern: null,
    stats: EntityStatistics(
      hp: 0,
      def: 0,
      str: 0,
    ),
    attackSoundFile: 'assets/sound_effects/tap.wav',
    blockSoundFile: 'assets/sound_effects/arrow-block.wav',
    spriteSheetFile: 'assets/sprites/blank.png',
    composedEnemies: [],
  );
  static var slimes = Wave(
    identifier: 'slimewave',
    attackPattern: const EnemyAttackPattern(
        BeatMatcher(
          part: 3,
          beat: 3,
        ),
        (partsPerBeat * 1.5) ~/ 1),
    stats: EntityStatistics(
      hp: 100,
      def: 0,
      str: 1,
    ),
    attackSoundFile: 'assets/sound_effects/tap.wav',
    blockSoundFile: 'assets/sound_effects/arrow-block.wav',
    spriteSheetFile: 'assets/sprites/slime_wave.png',
    composedEnemies: [
      EnemyList.blueSlime1,
      EnemyList.blueSlime2,
    ],
  );
}
