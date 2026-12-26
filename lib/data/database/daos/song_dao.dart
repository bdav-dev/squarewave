import 'package:drift/drift.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:squarewave/data/database/database.dart';
import 'package:squarewave/data/database/tables/songs.dart';

part 'song_dao.g.dart';

@DriftAccessor(tables: [Songs])
class SongDao extends DatabaseAccessor<AppDatabase> with _$SongDaoMixin {
  SongDao(super.db);

  Stream<List<Song>> getSongs() {
    return managers.songs.watch();
  }

  Future<Song> saveSong(SongsCompanion song) {
    return into(songs).insertReturning(song, onConflict: DoUpdate((_) => song));
  }
}

@Riverpod(keepAlive: true)
SongDao songDao(Ref ref) {
  final database = ref.watch(databaseProvider);
  return SongDao(database);
}
