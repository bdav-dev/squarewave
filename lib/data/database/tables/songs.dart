import 'package:drift/drift.dart';

class Songs extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get title => text()();
  IntColumn get durationInSeconds => integer().nullable()();
  IntColumn get trackNumber => integer().nullable()();
  IntColumn get trackTotal => integer().nullable()();
  IntColumn get diskNumber => integer().nullable()();
  IntColumn get diskTotal => integer().nullable()();
  IntColumn get year => integer().nullable()();
  IntColumn get bpm => integer().nullable()();
  TextColumn get comment => text().nullable()();
}
