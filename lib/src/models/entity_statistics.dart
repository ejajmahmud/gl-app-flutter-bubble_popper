class EntityStatistics {
  EntityStatistics({
    required int hp,
    required int str,
    required int def,
    this.mutable = false,
  })  : _hp = hp,
        _str = str,
        _def = def;
  final bool mutable;
  int _hp;
  int _str;
  int _def;

  int get hp => _hp;
  int get def => _def;
  int get str => _str;

  void setHp(int newValue) {
    if (mutable) {
      _hp = newValue;
    }
  }

  void setStr(int newValue) {
    if (mutable) {
      _str = newValue;
    }
  }

  void setDef(int newValue) {
    if (mutable) {
      _def = newValue;
    }
  }

  static from(EntityStatistics original, {bool mutable = true}) {
    return EntityStatistics(
      hp: original.hp,
      str: original.str,
      def: original.def,
      mutable: mutable,
    );
  }
}
