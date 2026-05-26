// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $DrinkCategoriesTable extends DrinkCategories
    with TableInfo<$DrinkCategoriesTable, DrinkCategory> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DrinkCategoriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  @override
  List<GeneratedColumn> get $columns => [id, name];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'drink_categories';
  @override
  VerificationContext validateIntegrity(
    Insertable<DrinkCategory> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  DrinkCategory map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DrinkCategory(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
    );
  }

  @override
  $DrinkCategoriesTable createAlias(String alias) {
    return $DrinkCategoriesTable(attachedDatabase, alias);
  }
}

class DrinkCategory extends DataClass implements Insertable<DrinkCategory> {
  final int id;
  final String name;
  const DrinkCategory({required this.id, required this.name});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    return map;
  }

  DrinkCategoriesCompanion toCompanion(bool nullToAbsent) {
    return DrinkCategoriesCompanion(id: Value(id), name: Value(name));
  }

  factory DrinkCategory.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DrinkCategory(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
    };
  }

  DrinkCategory copyWith({int? id, String? name}) =>
      DrinkCategory(id: id ?? this.id, name: name ?? this.name);
  DrinkCategory copyWithCompanion(DrinkCategoriesCompanion data) {
    return DrinkCategory(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DrinkCategory(')
          ..write('id: $id, ')
          ..write('name: $name')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DrinkCategory &&
          other.id == this.id &&
          other.name == this.name);
}

class DrinkCategoriesCompanion extends UpdateCompanion<DrinkCategory> {
  final Value<int> id;
  final Value<String> name;
  const DrinkCategoriesCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
  });
  DrinkCategoriesCompanion.insert({
    this.id = const Value.absent(),
    required String name,
  }) : name = Value(name);
  static Insertable<DrinkCategory> custom({
    Expression<int>? id,
    Expression<String>? name,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
    });
  }

  DrinkCategoriesCompanion copyWith({Value<int>? id, Value<String>? name}) {
    return DrinkCategoriesCompanion(id: id ?? this.id, name: name ?? this.name);
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DrinkCategoriesCompanion(')
          ..write('id: $id, ')
          ..write('name: $name')
          ..write(')'))
        .toString();
  }
}

class $DrinksTable extends Drinks with TableInfo<$DrinksTable, Drink> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DrinksTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _categoryIdMeta = const VerificationMeta(
    'categoryId',
  );
  @override
  late final GeneratedColumn<int> categoryId = GeneratedColumn<int>(
    'category_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES drink_categories (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _strengthMinMeta = const VerificationMeta(
    'strengthMin',
  );
  @override
  late final GeneratedColumn<double> strengthMin = GeneratedColumn<double>(
    'strength_min',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _strengthMaxMeta = const VerificationMeta(
    'strengthMax',
  );
  @override
  late final GeneratedColumn<double> strengthMax = GeneratedColumn<double>(
    'strength_max',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _iconPathMeta = const VerificationMeta(
    'iconPath',
  );
  @override
  late final GeneratedColumn<String> iconPath = GeneratedColumn<String>(
    'icon_path',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isCustomMeta = const VerificationMeta(
    'isCustom',
  );
  @override
  late final GeneratedColumn<bool> isCustom = GeneratedColumn<bool>(
    'is_custom',
    aliasedName,
    true,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_custom" IN (0, 1))',
    ),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    categoryId,
    name,
    strengthMin,
    strengthMax,
    iconPath,
    isCustom,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'drinks';
  @override
  VerificationContext validateIntegrity(
    Insertable<Drink> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('category_id')) {
      context.handle(
        _categoryIdMeta,
        categoryId.isAcceptableOrUnknown(data['category_id']!, _categoryIdMeta),
      );
    } else if (isInserting) {
      context.missing(_categoryIdMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('strength_min')) {
      context.handle(
        _strengthMinMeta,
        strengthMin.isAcceptableOrUnknown(
          data['strength_min']!,
          _strengthMinMeta,
        ),
      );
    }
    if (data.containsKey('strength_max')) {
      context.handle(
        _strengthMaxMeta,
        strengthMax.isAcceptableOrUnknown(
          data['strength_max']!,
          _strengthMaxMeta,
        ),
      );
    }
    if (data.containsKey('icon_path')) {
      context.handle(
        _iconPathMeta,
        iconPath.isAcceptableOrUnknown(data['icon_path']!, _iconPathMeta),
      );
    }
    if (data.containsKey('is_custom')) {
      context.handle(
        _isCustomMeta,
        isCustom.isAcceptableOrUnknown(data['is_custom']!, _isCustomMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Drink map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Drink(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      categoryId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}category_id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      strengthMin: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}strength_min'],
      ),
      strengthMax: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}strength_max'],
      ),
      iconPath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}icon_path'],
      ),
      isCustom: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_custom'],
      ),
    );
  }

  @override
  $DrinksTable createAlias(String alias) {
    return $DrinksTable(attachedDatabase, alias);
  }
}

class Drink extends DataClass implements Insertable<Drink> {
  final int id;
  final int categoryId;
  final String name;
  final double? strengthMin;
  final double? strengthMax;
  final String? iconPath;
  final bool? isCustom;
  const Drink({
    required this.id,
    required this.categoryId,
    required this.name,
    this.strengthMin,
    this.strengthMax,
    this.iconPath,
    this.isCustom,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['category_id'] = Variable<int>(categoryId);
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || strengthMin != null) {
      map['strength_min'] = Variable<double>(strengthMin);
    }
    if (!nullToAbsent || strengthMax != null) {
      map['strength_max'] = Variable<double>(strengthMax);
    }
    if (!nullToAbsent || iconPath != null) {
      map['icon_path'] = Variable<String>(iconPath);
    }
    if (!nullToAbsent || isCustom != null) {
      map['is_custom'] = Variable<bool>(isCustom);
    }
    return map;
  }

  DrinksCompanion toCompanion(bool nullToAbsent) {
    return DrinksCompanion(
      id: Value(id),
      categoryId: Value(categoryId),
      name: Value(name),
      strengthMin: strengthMin == null && nullToAbsent
          ? const Value.absent()
          : Value(strengthMin),
      strengthMax: strengthMax == null && nullToAbsent
          ? const Value.absent()
          : Value(strengthMax),
      iconPath: iconPath == null && nullToAbsent
          ? const Value.absent()
          : Value(iconPath),
      isCustom: isCustom == null && nullToAbsent
          ? const Value.absent()
          : Value(isCustom),
    );
  }

  factory Drink.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Drink(
      id: serializer.fromJson<int>(json['id']),
      categoryId: serializer.fromJson<int>(json['categoryId']),
      name: serializer.fromJson<String>(json['name']),
      strengthMin: serializer.fromJson<double?>(json['strengthMin']),
      strengthMax: serializer.fromJson<double?>(json['strengthMax']),
      iconPath: serializer.fromJson<String?>(json['iconPath']),
      isCustom: serializer.fromJson<bool?>(json['isCustom']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'categoryId': serializer.toJson<int>(categoryId),
      'name': serializer.toJson<String>(name),
      'strengthMin': serializer.toJson<double?>(strengthMin),
      'strengthMax': serializer.toJson<double?>(strengthMax),
      'iconPath': serializer.toJson<String?>(iconPath),
      'isCustom': serializer.toJson<bool?>(isCustom),
    };
  }

  Drink copyWith({
    int? id,
    int? categoryId,
    String? name,
    Value<double?> strengthMin = const Value.absent(),
    Value<double?> strengthMax = const Value.absent(),
    Value<String?> iconPath = const Value.absent(),
    Value<bool?> isCustom = const Value.absent(),
  }) => Drink(
    id: id ?? this.id,
    categoryId: categoryId ?? this.categoryId,
    name: name ?? this.name,
    strengthMin: strengthMin.present ? strengthMin.value : this.strengthMin,
    strengthMax: strengthMax.present ? strengthMax.value : this.strengthMax,
    iconPath: iconPath.present ? iconPath.value : this.iconPath,
    isCustom: isCustom.present ? isCustom.value : this.isCustom,
  );
  Drink copyWithCompanion(DrinksCompanion data) {
    return Drink(
      id: data.id.present ? data.id.value : this.id,
      categoryId: data.categoryId.present
          ? data.categoryId.value
          : this.categoryId,
      name: data.name.present ? data.name.value : this.name,
      strengthMin: data.strengthMin.present
          ? data.strengthMin.value
          : this.strengthMin,
      strengthMax: data.strengthMax.present
          ? data.strengthMax.value
          : this.strengthMax,
      iconPath: data.iconPath.present ? data.iconPath.value : this.iconPath,
      isCustom: data.isCustom.present ? data.isCustom.value : this.isCustom,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Drink(')
          ..write('id: $id, ')
          ..write('categoryId: $categoryId, ')
          ..write('name: $name, ')
          ..write('strengthMin: $strengthMin, ')
          ..write('strengthMax: $strengthMax, ')
          ..write('iconPath: $iconPath, ')
          ..write('isCustom: $isCustom')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    categoryId,
    name,
    strengthMin,
    strengthMax,
    iconPath,
    isCustom,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Drink &&
          other.id == this.id &&
          other.categoryId == this.categoryId &&
          other.name == this.name &&
          other.strengthMin == this.strengthMin &&
          other.strengthMax == this.strengthMax &&
          other.iconPath == this.iconPath &&
          other.isCustom == this.isCustom);
}

class DrinksCompanion extends UpdateCompanion<Drink> {
  final Value<int> id;
  final Value<int> categoryId;
  final Value<String> name;
  final Value<double?> strengthMin;
  final Value<double?> strengthMax;
  final Value<String?> iconPath;
  final Value<bool?> isCustom;
  const DrinksCompanion({
    this.id = const Value.absent(),
    this.categoryId = const Value.absent(),
    this.name = const Value.absent(),
    this.strengthMin = const Value.absent(),
    this.strengthMax = const Value.absent(),
    this.iconPath = const Value.absent(),
    this.isCustom = const Value.absent(),
  });
  DrinksCompanion.insert({
    this.id = const Value.absent(),
    required int categoryId,
    required String name,
    this.strengthMin = const Value.absent(),
    this.strengthMax = const Value.absent(),
    this.iconPath = const Value.absent(),
    this.isCustom = const Value.absent(),
  }) : categoryId = Value(categoryId),
       name = Value(name);
  static Insertable<Drink> custom({
    Expression<int>? id,
    Expression<int>? categoryId,
    Expression<String>? name,
    Expression<double>? strengthMin,
    Expression<double>? strengthMax,
    Expression<String>? iconPath,
    Expression<bool>? isCustom,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (categoryId != null) 'category_id': categoryId,
      if (name != null) 'name': name,
      if (strengthMin != null) 'strength_min': strengthMin,
      if (strengthMax != null) 'strength_max': strengthMax,
      if (iconPath != null) 'icon_path': iconPath,
      if (isCustom != null) 'is_custom': isCustom,
    });
  }

  DrinksCompanion copyWith({
    Value<int>? id,
    Value<int>? categoryId,
    Value<String>? name,
    Value<double?>? strengthMin,
    Value<double?>? strengthMax,
    Value<String?>? iconPath,
    Value<bool?>? isCustom,
  }) {
    return DrinksCompanion(
      id: id ?? this.id,
      categoryId: categoryId ?? this.categoryId,
      name: name ?? this.name,
      strengthMin: strengthMin ?? this.strengthMin,
      strengthMax: strengthMax ?? this.strengthMax,
      iconPath: iconPath ?? this.iconPath,
      isCustom: isCustom ?? this.isCustom,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (categoryId.present) {
      map['category_id'] = Variable<int>(categoryId.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (strengthMin.present) {
      map['strength_min'] = Variable<double>(strengthMin.value);
    }
    if (strengthMax.present) {
      map['strength_max'] = Variable<double>(strengthMax.value);
    }
    if (iconPath.present) {
      map['icon_path'] = Variable<String>(iconPath.value);
    }
    if (isCustom.present) {
      map['is_custom'] = Variable<bool>(isCustom.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DrinksCompanion(')
          ..write('id: $id, ')
          ..write('categoryId: $categoryId, ')
          ..write('name: $name, ')
          ..write('strengthMin: $strengthMin, ')
          ..write('strengthMax: $strengthMax, ')
          ..write('iconPath: $iconPath, ')
          ..write('isCustom: $isCustom')
          ..write(')'))
        .toString();
  }
}

class $DrinkEntriesTable extends DrinkEntries
    with TableInfo<$DrinkEntriesTable, DrinkEntry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DrinkEntriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _drinkIdMeta = const VerificationMeta(
    'drinkId',
  );
  @override
  late final GeneratedColumn<int> drinkId = GeneratedColumn<int>(
    'drink_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES drinks (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _dateMeta = const VerificationMeta('date');
  @override
  late final GeneratedColumn<String> date = GeneratedColumn<String>(
    'date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _volumeLMeta = const VerificationMeta(
    'volumeL',
  );
  @override
  late final GeneratedColumn<double> volumeL = GeneratedColumn<double>(
    'volume_l',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [id, drinkId, date, volumeL];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'drink_entries';
  @override
  VerificationContext validateIntegrity(
    Insertable<DrinkEntry> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('drink_id')) {
      context.handle(
        _drinkIdMeta,
        drinkId.isAcceptableOrUnknown(data['drink_id']!, _drinkIdMeta),
      );
    } else if (isInserting) {
      context.missing(_drinkIdMeta);
    }
    if (data.containsKey('date')) {
      context.handle(
        _dateMeta,
        date.isAcceptableOrUnknown(data['date']!, _dateMeta),
      );
    } else if (isInserting) {
      context.missing(_dateMeta);
    }
    if (data.containsKey('volume_l')) {
      context.handle(
        _volumeLMeta,
        volumeL.isAcceptableOrUnknown(data['volume_l']!, _volumeLMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  DrinkEntry map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DrinkEntry(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      drinkId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}drink_id'],
      )!,
      date: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}date'],
      )!,
      volumeL: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}volume_l'],
      ),
    );
  }

  @override
  $DrinkEntriesTable createAlias(String alias) {
    return $DrinkEntriesTable(attachedDatabase, alias);
  }
}

class DrinkEntry extends DataClass implements Insertable<DrinkEntry> {
  final int id;
  final int drinkId;
  final String date;
  final double? volumeL;
  const DrinkEntry({
    required this.id,
    required this.drinkId,
    required this.date,
    this.volumeL,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['drink_id'] = Variable<int>(drinkId);
    map['date'] = Variable<String>(date);
    if (!nullToAbsent || volumeL != null) {
      map['volume_l'] = Variable<double>(volumeL);
    }
    return map;
  }

  DrinkEntriesCompanion toCompanion(bool nullToAbsent) {
    return DrinkEntriesCompanion(
      id: Value(id),
      drinkId: Value(drinkId),
      date: Value(date),
      volumeL: volumeL == null && nullToAbsent
          ? const Value.absent()
          : Value(volumeL),
    );
  }

  factory DrinkEntry.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DrinkEntry(
      id: serializer.fromJson<int>(json['id']),
      drinkId: serializer.fromJson<int>(json['drinkId']),
      date: serializer.fromJson<String>(json['date']),
      volumeL: serializer.fromJson<double?>(json['volumeL']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'drinkId': serializer.toJson<int>(drinkId),
      'date': serializer.toJson<String>(date),
      'volumeL': serializer.toJson<double?>(volumeL),
    };
  }

  DrinkEntry copyWith({
    int? id,
    int? drinkId,
    String? date,
    Value<double?> volumeL = const Value.absent(),
  }) => DrinkEntry(
    id: id ?? this.id,
    drinkId: drinkId ?? this.drinkId,
    date: date ?? this.date,
    volumeL: volumeL.present ? volumeL.value : this.volumeL,
  );
  DrinkEntry copyWithCompanion(DrinkEntriesCompanion data) {
    return DrinkEntry(
      id: data.id.present ? data.id.value : this.id,
      drinkId: data.drinkId.present ? data.drinkId.value : this.drinkId,
      date: data.date.present ? data.date.value : this.date,
      volumeL: data.volumeL.present ? data.volumeL.value : this.volumeL,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DrinkEntry(')
          ..write('id: $id, ')
          ..write('drinkId: $drinkId, ')
          ..write('date: $date, ')
          ..write('volumeL: $volumeL')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, drinkId, date, volumeL);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DrinkEntry &&
          other.id == this.id &&
          other.drinkId == this.drinkId &&
          other.date == this.date &&
          other.volumeL == this.volumeL);
}

class DrinkEntriesCompanion extends UpdateCompanion<DrinkEntry> {
  final Value<int> id;
  final Value<int> drinkId;
  final Value<String> date;
  final Value<double?> volumeL;
  const DrinkEntriesCompanion({
    this.id = const Value.absent(),
    this.drinkId = const Value.absent(),
    this.date = const Value.absent(),
    this.volumeL = const Value.absent(),
  });
  DrinkEntriesCompanion.insert({
    this.id = const Value.absent(),
    required int drinkId,
    required String date,
    this.volumeL = const Value.absent(),
  }) : drinkId = Value(drinkId),
       date = Value(date);
  static Insertable<DrinkEntry> custom({
    Expression<int>? id,
    Expression<int>? drinkId,
    Expression<String>? date,
    Expression<double>? volumeL,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (drinkId != null) 'drink_id': drinkId,
      if (date != null) 'date': date,
      if (volumeL != null) 'volume_l': volumeL,
    });
  }

  DrinkEntriesCompanion copyWith({
    Value<int>? id,
    Value<int>? drinkId,
    Value<String>? date,
    Value<double?>? volumeL,
  }) {
    return DrinkEntriesCompanion(
      id: id ?? this.id,
      drinkId: drinkId ?? this.drinkId,
      date: date ?? this.date,
      volumeL: volumeL ?? this.volumeL,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (drinkId.present) {
      map['drink_id'] = Variable<int>(drinkId.value);
    }
    if (date.present) {
      map['date'] = Variable<String>(date.value);
    }
    if (volumeL.present) {
      map['volume_l'] = Variable<double>(volumeL.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DrinkEntriesCompanion(')
          ..write('id: $id, ')
          ..write('drinkId: $drinkId, ')
          ..write('date: $date, ')
          ..write('volumeL: $volumeL')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $DrinkCategoriesTable drinkCategories = $DrinkCategoriesTable(
    this,
  );
  late final $DrinksTable drinks = $DrinksTable(this);
  late final $DrinkEntriesTable drinkEntries = $DrinkEntriesTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    drinkCategories,
    drinks,
    drinkEntries,
  ];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules([
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'drink_categories',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('drinks', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'drinks',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('drink_entries', kind: UpdateKind.delete)],
    ),
  ]);
}

typedef $$DrinkCategoriesTableCreateCompanionBuilder =
    DrinkCategoriesCompanion Function({Value<int> id, required String name});
typedef $$DrinkCategoriesTableUpdateCompanionBuilder =
    DrinkCategoriesCompanion Function({Value<int> id, Value<String> name});

final class $$DrinkCategoriesTableReferences
    extends
        BaseReferences<_$AppDatabase, $DrinkCategoriesTable, DrinkCategory> {
  $$DrinkCategoriesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<$DrinksTable, List<Drink>> _drinksRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.drinks,
    aliasName: $_aliasNameGenerator(
      db.drinkCategories.id,
      db.drinks.categoryId,
    ),
  );

  $$DrinksTableProcessedTableManager get drinksRefs {
    final manager = $$DrinksTableTableManager(
      $_db,
      $_db.drinks,
    ).filter((f) => f.categoryId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_drinksRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$DrinkCategoriesTableFilterComposer
    extends Composer<_$AppDatabase, $DrinkCategoriesTable> {
  $$DrinkCategoriesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> drinksRefs(
    Expression<bool> Function($$DrinksTableFilterComposer f) f,
  ) {
    final $$DrinksTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.drinks,
      getReferencedColumn: (t) => t.categoryId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DrinksTableFilterComposer(
            $db: $db,
            $table: $db.drinks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$DrinkCategoriesTableOrderingComposer
    extends Composer<_$AppDatabase, $DrinkCategoriesTable> {
  $$DrinkCategoriesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$DrinkCategoriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $DrinkCategoriesTable> {
  $$DrinkCategoriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  Expression<T> drinksRefs<T extends Object>(
    Expression<T> Function($$DrinksTableAnnotationComposer a) f,
  ) {
    final $$DrinksTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.drinks,
      getReferencedColumn: (t) => t.categoryId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DrinksTableAnnotationComposer(
            $db: $db,
            $table: $db.drinks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$DrinkCategoriesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $DrinkCategoriesTable,
          DrinkCategory,
          $$DrinkCategoriesTableFilterComposer,
          $$DrinkCategoriesTableOrderingComposer,
          $$DrinkCategoriesTableAnnotationComposer,
          $$DrinkCategoriesTableCreateCompanionBuilder,
          $$DrinkCategoriesTableUpdateCompanionBuilder,
          (DrinkCategory, $$DrinkCategoriesTableReferences),
          DrinkCategory,
          PrefetchHooks Function({bool drinksRefs})
        > {
  $$DrinkCategoriesTableTableManager(
    _$AppDatabase db,
    $DrinkCategoriesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DrinkCategoriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DrinkCategoriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DrinkCategoriesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
              }) => DrinkCategoriesCompanion(id: id, name: name),
          createCompanionCallback:
              ({Value<int> id = const Value.absent(), required String name}) =>
                  DrinkCategoriesCompanion.insert(id: id, name: name),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$DrinkCategoriesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({drinksRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (drinksRefs) db.drinks],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (drinksRefs)
                    await $_getPrefetchedData<
                      DrinkCategory,
                      $DrinkCategoriesTable,
                      Drink
                    >(
                      currentTable: table,
                      referencedTable: $$DrinkCategoriesTableReferences
                          ._drinksRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$DrinkCategoriesTableReferences(
                            db,
                            table,
                            p0,
                          ).drinksRefs,
                      referencedItemsForCurrentItem: (item, referencedItems) =>
                          referencedItems.where((e) => e.categoryId == item.id),
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$DrinkCategoriesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $DrinkCategoriesTable,
      DrinkCategory,
      $$DrinkCategoriesTableFilterComposer,
      $$DrinkCategoriesTableOrderingComposer,
      $$DrinkCategoriesTableAnnotationComposer,
      $$DrinkCategoriesTableCreateCompanionBuilder,
      $$DrinkCategoriesTableUpdateCompanionBuilder,
      (DrinkCategory, $$DrinkCategoriesTableReferences),
      DrinkCategory,
      PrefetchHooks Function({bool drinksRefs})
    >;
typedef $$DrinksTableCreateCompanionBuilder =
    DrinksCompanion Function({
      Value<int> id,
      required int categoryId,
      required String name,
      Value<double?> strengthMin,
      Value<double?> strengthMax,
      Value<String?> iconPath,
      Value<bool?> isCustom,
    });
typedef $$DrinksTableUpdateCompanionBuilder =
    DrinksCompanion Function({
      Value<int> id,
      Value<int> categoryId,
      Value<String> name,
      Value<double?> strengthMin,
      Value<double?> strengthMax,
      Value<String?> iconPath,
      Value<bool?> isCustom,
    });

final class $$DrinksTableReferences
    extends BaseReferences<_$AppDatabase, $DrinksTable, Drink> {
  $$DrinksTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $DrinkCategoriesTable _categoryIdTable(_$AppDatabase db) =>
      db.drinkCategories.createAlias(
        $_aliasNameGenerator(db.drinks.categoryId, db.drinkCategories.id),
      );

  $$DrinkCategoriesTableProcessedTableManager get categoryId {
    final $_column = $_itemColumn<int>('category_id')!;

    final manager = $$DrinkCategoriesTableTableManager(
      $_db,
      $_db.drinkCategories,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_categoryIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$DrinkEntriesTable, List<DrinkEntry>>
  _drinkEntriesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.drinkEntries,
    aliasName: $_aliasNameGenerator(db.drinks.id, db.drinkEntries.drinkId),
  );

  $$DrinkEntriesTableProcessedTableManager get drinkEntriesRefs {
    final manager = $$DrinkEntriesTableTableManager(
      $_db,
      $_db.drinkEntries,
    ).filter((f) => f.drinkId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_drinkEntriesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$DrinksTableFilterComposer
    extends Composer<_$AppDatabase, $DrinksTable> {
  $$DrinksTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get strengthMin => $composableBuilder(
    column: $table.strengthMin,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get strengthMax => $composableBuilder(
    column: $table.strengthMax,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get iconPath => $composableBuilder(
    column: $table.iconPath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isCustom => $composableBuilder(
    column: $table.isCustom,
    builder: (column) => ColumnFilters(column),
  );

  $$DrinkCategoriesTableFilterComposer get categoryId {
    final $$DrinkCategoriesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.categoryId,
      referencedTable: $db.drinkCategories,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DrinkCategoriesTableFilterComposer(
            $db: $db,
            $table: $db.drinkCategories,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> drinkEntriesRefs(
    Expression<bool> Function($$DrinkEntriesTableFilterComposer f) f,
  ) {
    final $$DrinkEntriesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.drinkEntries,
      getReferencedColumn: (t) => t.drinkId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DrinkEntriesTableFilterComposer(
            $db: $db,
            $table: $db.drinkEntries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$DrinksTableOrderingComposer
    extends Composer<_$AppDatabase, $DrinksTable> {
  $$DrinksTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get strengthMin => $composableBuilder(
    column: $table.strengthMin,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get strengthMax => $composableBuilder(
    column: $table.strengthMax,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get iconPath => $composableBuilder(
    column: $table.iconPath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isCustom => $composableBuilder(
    column: $table.isCustom,
    builder: (column) => ColumnOrderings(column),
  );

  $$DrinkCategoriesTableOrderingComposer get categoryId {
    final $$DrinkCategoriesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.categoryId,
      referencedTable: $db.drinkCategories,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DrinkCategoriesTableOrderingComposer(
            $db: $db,
            $table: $db.drinkCategories,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$DrinksTableAnnotationComposer
    extends Composer<_$AppDatabase, $DrinksTable> {
  $$DrinksTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<double> get strengthMin => $composableBuilder(
    column: $table.strengthMin,
    builder: (column) => column,
  );

  GeneratedColumn<double> get strengthMax => $composableBuilder(
    column: $table.strengthMax,
    builder: (column) => column,
  );

  GeneratedColumn<String> get iconPath =>
      $composableBuilder(column: $table.iconPath, builder: (column) => column);

  GeneratedColumn<bool> get isCustom =>
      $composableBuilder(column: $table.isCustom, builder: (column) => column);

  $$DrinkCategoriesTableAnnotationComposer get categoryId {
    final $$DrinkCategoriesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.categoryId,
      referencedTable: $db.drinkCategories,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DrinkCategoriesTableAnnotationComposer(
            $db: $db,
            $table: $db.drinkCategories,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> drinkEntriesRefs<T extends Object>(
    Expression<T> Function($$DrinkEntriesTableAnnotationComposer a) f,
  ) {
    final $$DrinkEntriesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.drinkEntries,
      getReferencedColumn: (t) => t.drinkId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DrinkEntriesTableAnnotationComposer(
            $db: $db,
            $table: $db.drinkEntries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$DrinksTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $DrinksTable,
          Drink,
          $$DrinksTableFilterComposer,
          $$DrinksTableOrderingComposer,
          $$DrinksTableAnnotationComposer,
          $$DrinksTableCreateCompanionBuilder,
          $$DrinksTableUpdateCompanionBuilder,
          (Drink, $$DrinksTableReferences),
          Drink,
          PrefetchHooks Function({bool categoryId, bool drinkEntriesRefs})
        > {
  $$DrinksTableTableManager(_$AppDatabase db, $DrinksTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DrinksTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DrinksTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DrinksTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> categoryId = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<double?> strengthMin = const Value.absent(),
                Value<double?> strengthMax = const Value.absent(),
                Value<String?> iconPath = const Value.absent(),
                Value<bool?> isCustom = const Value.absent(),
              }) => DrinksCompanion(
                id: id,
                categoryId: categoryId,
                name: name,
                strengthMin: strengthMin,
                strengthMax: strengthMax,
                iconPath: iconPath,
                isCustom: isCustom,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int categoryId,
                required String name,
                Value<double?> strengthMin = const Value.absent(),
                Value<double?> strengthMax = const Value.absent(),
                Value<String?> iconPath = const Value.absent(),
                Value<bool?> isCustom = const Value.absent(),
              }) => DrinksCompanion.insert(
                id: id,
                categoryId: categoryId,
                name: name,
                strengthMin: strengthMin,
                strengthMax: strengthMax,
                iconPath: iconPath,
                isCustom: isCustom,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) =>
                    (e.readTable(table), $$DrinksTableReferences(db, table, e)),
              )
              .toList(),
          prefetchHooksCallback:
              ({categoryId = false, drinkEntriesRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (drinkEntriesRefs) db.drinkEntries,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (categoryId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.categoryId,
                                    referencedTable: $$DrinksTableReferences
                                        ._categoryIdTable(db),
                                    referencedColumn: $$DrinksTableReferences
                                        ._categoryIdTable(db)
                                        .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (drinkEntriesRefs)
                        await $_getPrefetchedData<
                          Drink,
                          $DrinksTable,
                          DrinkEntry
                        >(
                          currentTable: table,
                          referencedTable: $$DrinksTableReferences
                              ._drinkEntriesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$DrinksTableReferences(
                                db,
                                table,
                                p0,
                              ).drinkEntriesRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.drinkId == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$DrinksTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $DrinksTable,
      Drink,
      $$DrinksTableFilterComposer,
      $$DrinksTableOrderingComposer,
      $$DrinksTableAnnotationComposer,
      $$DrinksTableCreateCompanionBuilder,
      $$DrinksTableUpdateCompanionBuilder,
      (Drink, $$DrinksTableReferences),
      Drink,
      PrefetchHooks Function({bool categoryId, bool drinkEntriesRefs})
    >;
typedef $$DrinkEntriesTableCreateCompanionBuilder =
    DrinkEntriesCompanion Function({
      Value<int> id,
      required int drinkId,
      required String date,
      Value<double?> volumeL,
    });
typedef $$DrinkEntriesTableUpdateCompanionBuilder =
    DrinkEntriesCompanion Function({
      Value<int> id,
      Value<int> drinkId,
      Value<String> date,
      Value<double?> volumeL,
    });

final class $$DrinkEntriesTableReferences
    extends BaseReferences<_$AppDatabase, $DrinkEntriesTable, DrinkEntry> {
  $$DrinkEntriesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $DrinksTable _drinkIdTable(_$AppDatabase db) => db.drinks.createAlias(
    $_aliasNameGenerator(db.drinkEntries.drinkId, db.drinks.id),
  );

  $$DrinksTableProcessedTableManager get drinkId {
    final $_column = $_itemColumn<int>('drink_id')!;

    final manager = $$DrinksTableTableManager(
      $_db,
      $_db.drinks,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_drinkIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$DrinkEntriesTableFilterComposer
    extends Composer<_$AppDatabase, $DrinkEntriesTable> {
  $$DrinkEntriesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get volumeL => $composableBuilder(
    column: $table.volumeL,
    builder: (column) => ColumnFilters(column),
  );

  $$DrinksTableFilterComposer get drinkId {
    final $$DrinksTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.drinkId,
      referencedTable: $db.drinks,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DrinksTableFilterComposer(
            $db: $db,
            $table: $db.drinks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$DrinkEntriesTableOrderingComposer
    extends Composer<_$AppDatabase, $DrinkEntriesTable> {
  $$DrinkEntriesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get volumeL => $composableBuilder(
    column: $table.volumeL,
    builder: (column) => ColumnOrderings(column),
  );

  $$DrinksTableOrderingComposer get drinkId {
    final $$DrinksTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.drinkId,
      referencedTable: $db.drinks,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DrinksTableOrderingComposer(
            $db: $db,
            $table: $db.drinks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$DrinkEntriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $DrinkEntriesTable> {
  $$DrinkEntriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get date =>
      $composableBuilder(column: $table.date, builder: (column) => column);

  GeneratedColumn<double> get volumeL =>
      $composableBuilder(column: $table.volumeL, builder: (column) => column);

  $$DrinksTableAnnotationComposer get drinkId {
    final $$DrinksTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.drinkId,
      referencedTable: $db.drinks,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DrinksTableAnnotationComposer(
            $db: $db,
            $table: $db.drinks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$DrinkEntriesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $DrinkEntriesTable,
          DrinkEntry,
          $$DrinkEntriesTableFilterComposer,
          $$DrinkEntriesTableOrderingComposer,
          $$DrinkEntriesTableAnnotationComposer,
          $$DrinkEntriesTableCreateCompanionBuilder,
          $$DrinkEntriesTableUpdateCompanionBuilder,
          (DrinkEntry, $$DrinkEntriesTableReferences),
          DrinkEntry,
          PrefetchHooks Function({bool drinkId})
        > {
  $$DrinkEntriesTableTableManager(_$AppDatabase db, $DrinkEntriesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DrinkEntriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DrinkEntriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DrinkEntriesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> drinkId = const Value.absent(),
                Value<String> date = const Value.absent(),
                Value<double?> volumeL = const Value.absent(),
              }) => DrinkEntriesCompanion(
                id: id,
                drinkId: drinkId,
                date: date,
                volumeL: volumeL,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int drinkId,
                required String date,
                Value<double?> volumeL = const Value.absent(),
              }) => DrinkEntriesCompanion.insert(
                id: id,
                drinkId: drinkId,
                date: date,
                volumeL: volumeL,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$DrinkEntriesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({drinkId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (drinkId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.drinkId,
                                referencedTable: $$DrinkEntriesTableReferences
                                    ._drinkIdTable(db),
                                referencedColumn: $$DrinkEntriesTableReferences
                                    ._drinkIdTable(db)
                                    .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$DrinkEntriesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $DrinkEntriesTable,
      DrinkEntry,
      $$DrinkEntriesTableFilterComposer,
      $$DrinkEntriesTableOrderingComposer,
      $$DrinkEntriesTableAnnotationComposer,
      $$DrinkEntriesTableCreateCompanionBuilder,
      $$DrinkEntriesTableUpdateCompanionBuilder,
      (DrinkEntry, $$DrinkEntriesTableReferences),
      DrinkEntry,
      PrefetchHooks Function({bool drinkId})
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$DrinkCategoriesTableTableManager get drinkCategories =>
      $$DrinkCategoriesTableTableManager(_db, _db.drinkCategories);
  $$DrinksTableTableManager get drinks =>
      $$DrinksTableTableManager(_db, _db.drinks);
  $$DrinkEntriesTableTableManager get drinkEntries =>
      $$DrinkEntriesTableTableManager(_db, _db.drinkEntries);
}
