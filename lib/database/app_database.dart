import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;
import 'dart:io';

part 'app_database.g.dart';

class DrinkCategories extends Table {
  IntColumn get id => integer().autoIncrement()();

  TextColumn get name => text().unique()();
}

class Drinks extends Table {
  IntColumn get id => integer().autoIncrement()();

  IntColumn get categoryId =>
      integer().references(DrinkCategories, #id, onDelete: KeyAction.cascade)();

  TextColumn get name => text().unique()();

  RealColumn get strengthMin => real().nullable()();

  RealColumn get strengthMax => real().nullable()();

  TextColumn get iconPath => text().nullable()();

  BoolColumn get isCustom => boolean().nullable()();
}

class DrinkEntries extends Table {
  IntColumn get id => integer().autoIncrement()();

  IntColumn get drinkId =>
      integer().references(Drinks, #id, onDelete: KeyAction.cascade)();

  TextColumn get date => text()();

  RealColumn get volumeL => real().nullable()();
}

@DriftDatabase(tables: [DrinkCategories, Drinks, DrinkEntries])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 1;
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dbFolder = await getApplicationDocumentsDirectory();
    final file = File(p.join(dbFolder.path, 'alco_frog.sqlite'));
    return NativeDatabase.createBackgroundConnection(file);
  });
}
