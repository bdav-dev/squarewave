import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:path_provider/path_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:squarewave/data/database/tables/albums.dart';
import 'package:squarewave/data/database/tables/albums_songs.dart';
import 'package:squarewave/data/database/tables/artists.dart';
import 'package:squarewave/data/database/tables/songs.dart';
import 'package:squarewave/data/database/tables/songs_artists.dart';

part 'database.g.dart';

@DriftDatabase(tables: [Albums, AlbumsSongs, Artists, Songs, SongsArtists])
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? executor]) : super(executor ?? _openConnection());

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    beforeOpen: (details) async {
      await customStatement('PRAGMA foreign_keys = ON');
    },
  );

  static QueryExecutor _openConnection() {
    return driftDatabase(
      name: 'squarewave_database',
      native: const DriftNativeOptions(
        databaseDirectory: getApplicationSupportDirectory,
      ),
    );
  }
}

@Riverpod(keepAlive: true)
AppDatabase database(Ref ref) {
  final database = AppDatabase();
  ref.onDispose(database.close);

  return database;
}
