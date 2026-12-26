import 'package:drift/drift.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:squarewave/data/database/daos/album_dao.dart';
import 'package:squarewave/data/database/database.dart' as database;
import 'package:squarewave/domain/models/album.dart' as domain;

class AlbumRepository {
  final AlbumDao dao;

  AlbumRepository({required this.dao});

  Stream<List<domain.Album>> getAlbums() {
    return dao.getAlbums().map((databaseAlbums) => databaseAlbums.map(_createDomainAlbum).toList());
  }

  Future<domain.Album> saveAlbum(domain.Album album) async {
    final savedDatabaseAlbum = await dao.saveAlbum(_createDatabaseAlbumsCompanion(album));
    return _createDomainAlbum(savedDatabaseAlbum);
  }

  domain.Album _createDomainAlbum(database.Album databaseAlbum) {
    return domain.Album(
      databaseId: databaseAlbum.id,
      title: databaseAlbum.title,
      isCompilation: databaseAlbum.compilation,
    );
  }

  database.AlbumsCompanion _createDatabaseAlbumsCompanion(domain.Album domainAlbum) {
    return database.AlbumsCompanion(
      id: Value.absentIfNull(domainAlbum.databaseId),
      title: Value(domainAlbum.title),
      compilation: Value(domainAlbum.isCompilation),
    );
  }
}

@Riverpod(keepAlive: true)
AlbumRepository albumRepository(Ref ref) {
  final albumDao = ref.watch(albumDaoProvider);
  return AlbumRepository(dao: albumDao);
}
