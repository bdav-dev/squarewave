import 'package:drift/drift.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:squarewave/data/database/database.dart';
import 'package:squarewave/data/database/tables/albums.dart';

part 'album_dao.g.dart';

@DriftAccessor(tables: [Albums])
class AlbumDao extends DatabaseAccessor<AppDatabase> with _$AlbumDaoMixin {
  AlbumDao(super.db);

  Stream<List<Album>> getAlbums() {
    return managers.albums.watch();
  }

  Future<Album> saveAlbum(AlbumsCompanion album) {
    return into(albums).insertReturning(album, onConflict: DoUpdate((_) => album));
  }
}

@Riverpod(keepAlive: true)
AlbumDao albumDao(Ref ref) {
  final database = ref.watch(databaseProvider);
  return AlbumDao(database);
}
