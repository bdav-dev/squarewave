import 'package:drift/drift.dart';
import 'package:squarewave/data/database/tables/artists.dart';
import 'package:squarewave/data/database/tables/songs.dart';

class SongArtists extends Table {
  IntColumn get song => integer().references(Songs, #id, onDelete: .cascade)();
  IntColumn get artist =>
      integer().references(Artists, #id, onDelete: .restrict)();
  IntColumn get position => integer()();

  @override
  Set<Column> get primaryKey => {song, artist};
}
