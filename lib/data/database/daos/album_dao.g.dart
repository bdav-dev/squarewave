// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'album_dao.dart';

// ignore_for_file: type=lint
mixin _$AlbumDaoMixin on DatabaseAccessor<AppDatabase> {
  $AlbumsTable get albums => attachedDatabase.albums;
  AlbumDaoManager get managers => AlbumDaoManager(this);
}

class AlbumDaoManager {
  final _$AlbumDaoMixin _db;
  AlbumDaoManager(this._db);
  $$AlbumsTableTableManager get albums =>
      $$AlbumsTableTableManager(_db.attachedDatabase, _db.albums);
}

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(albumDao)
final albumDaoProvider = AlbumDaoProvider._();

final class AlbumDaoProvider
    extends $FunctionalProvider<AlbumDao, AlbumDao, AlbumDao>
    with $Provider<AlbumDao> {
  AlbumDaoProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'albumDaoProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$albumDaoHash();

  @$internal
  @override
  $ProviderElement<AlbumDao> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  AlbumDao create(Ref ref) {
    return albumDao(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AlbumDao value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AlbumDao>(value),
    );
  }
}

String _$albumDaoHash() => r'd77f1381d859e65090fda8664e5372d2a831651f';
