import 'package:drift/drift.dart';

class Songs extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get title => text()();
  IntColumn get durationInSeconds => integer().nullable()();
  IntColumn get position => integer().nullable()();
  IntColumn get ofPosition => integer().nullable()();
  IntColumn get cd => integer().nullable()();
  IntColumn get ofCd => integer().nullable()();
  IntColumn get year => integer().nullable()();
  IntColumn get bpm => integer().nullable()();
  TextColumn get comment => text().nullable()();
}
