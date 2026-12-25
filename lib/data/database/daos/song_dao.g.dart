// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'song_dao.dart';

// ignore_for_file: type=lint
mixin _$SongDaoMixin on DatabaseAccessor<AppDatabase> {
  $AlbumsTable get albums => attachedDatabase.albums;
  $SongsTable get songs => attachedDatabase.songs;
  SongDaoManager get managers => SongDaoManager(this);
}

class SongDaoManager {
  final _$SongDaoMixin _db;
  SongDaoManager(this._db);
  $$AlbumsTableTableManager get albums =>
      $$AlbumsTableTableManager(_db.attachedDatabase, _db.albums);
  $$SongsTableTableManager get songs =>
      $$SongsTableTableManager(_db.attachedDatabase, _db.songs);
}

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(songDao)
final songDaoProvider = SongDaoProvider._();

final class SongDaoProvider
    extends $FunctionalProvider<SongDao, SongDao, SongDao>
    with $Provider<SongDao> {
  SongDaoProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'songDaoProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$songDaoHash();

  @$internal
  @override
  $ProviderElement<SongDao> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  SongDao create(Ref ref) {
    return songDao(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SongDao value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SongDao>(value),
    );
  }
}

String _$songDaoHash() => r'280746c3b14bf2346f84ad86e0fccc34e50358ef';
