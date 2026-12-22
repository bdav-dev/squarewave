
import 'package:drift/drift.dart';
import 'package:squarewave/data/database/tables/albums.dart';
import 'package:squarewave/data/database/tables/songs.dart';

class AlbumsSongs extends Table {
  IntColumn get album =>
      integer().references(Albums, #id, onDelete: .cascade)();
  IntColumn get song =>
      integer().references(Songs, #id, onDelete: .cascade)();

  @override
  Set<Column> get primaryKey => {album, song};
}