import 'package:drift/drift.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:squarewave/core/extensions/nullable_extensions.dart';
import 'package:squarewave/data/database/daos/song_dao.dart';
import 'package:squarewave/data/database/database.dart' as database;
import 'package:squarewave/domain/models/song.dart' as domain;

class SongRepository {
  final SongDao dao;

  SongRepository({required this.dao});

  Stream<List<domain.Song>> getSongs() {
    return dao.getSongs().map((databaseSongs) => databaseSongs.map(_createDomainSong).toList());
  }

  Future<domain.Song> saveSong(domain.Song song) async {
    final savedDatabaseSong = await dao.saveSong(_createDatabaseSongCompanion(song));
    return _createDomainSong(savedDatabaseSong);
  }

  domain.Song _createDomainSong(database.Song databaseSong) {
    return domain.Song(
      databaseId: databaseSong.id,
      title: databaseSong.title,
      duration: databaseSong.durationInSeconds.map((durationInSeconds) => Duration(seconds: durationInSeconds)),
      trackNumber: databaseSong.trackNumber,
      trackTotal: databaseSong.trackTotal,
      diskNumber: databaseSong.diskNumber,
      diskTotal: databaseSong.diskTotal,
      year: databaseSong.year,
      bpm: databaseSong.bpm,
      comment: databaseSong.comment,
    );
  }

  database.SongsCompanion _createDatabaseSongCompanion(domain.Song domainSong) {
    return database.SongsCompanion(
      id: Value.absentIfNull(domainSong.databaseId),
      title: Value(domainSong.title),
      durationInSeconds: Value(domainSong.duration.map((value) => value.inSeconds)),
      trackNumber: Value(domainSong.trackNumber),
      trackTotal: Value(domainSong.trackTotal),
      diskNumber: Value(domainSong.diskNumber),
      diskTotal: Value(domainSong.diskTotal),
      year: Value(domainSong.year),
      bpm: Value(domainSong.bpm),
      comment: Value(domainSong.comment),
    );
  }
}

@Riverpod(keepAlive: true)
SongRepository songRepository(Ref ref) {
  final songDao = ref.watch(songDaoProvider);
  return SongRepository(dao: songDao);
}
