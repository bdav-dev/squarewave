# Database Architecture (ERD)

```PlantUML
@startuml

hide circle

entity "Song" as song {
    * id: INT
    --
    title: VARCHAR
    position: nullable INT
    of_position: nullable INT
    cd: nullable INT
    of_cd: nullable INT
    year: nullable INT
    bpm: nullable INT
    comment: nullable VARCHAR
    cover_art: nullable FILE_REF
    duration_in_seconds: INT
    file: FILE_REF
}

entity "Album" as album {
    * id: INT
    --
    title: VARCHAR
    compilation: BOOLEAN
}

entity "Artist" as artist {
    * id: INT
    --
    name: VARCHAR
    image: FILE_REF
}

entity "Genre" as genre {
    * id: INT
    --
    name: VARCHAR
}

entity "Composer" as composer {
    * id: INT
    --
    name: VARCHAR
}

entity "Playlist" as playlist {
    * id: INT
    --
    name: VARCHAR
    cover_art: FILE_REF
}

entity "Library" as library {
    * id: INT
    --
    name: VARCHAR
}

entity "SongArtist" as songArtist {
    * song_id: INT <<FK>>
    * artist_id: INT <<FK>>
    --
    position: INT
}

entity "AlbumArtist" as albumArtist {
    * album_id: INT <<FK>>
    * artist_id: INT <<FK>>
    --
    position: INT
}

entity "SongComposer" as songComposer {
    * song_id: INT <<FK>>
    * composer_id: INT <<FK>>
    --
    position: INT
}

entity "PlaylistSong" as playlistSong {
    * playlist_id: INT <<FK>>
    * song_id: INT <<FK>>
    --
    position: INT
}

entity "LibraryPlaylist" as libraryPlaylist {
    * library_id: INT <<FK>>
    * playlist_id: INT <<FK>>
    --
    position: INT
}

album |o--|{ song: contains

song }o--o| genre: has

library }|--o{ song: contains

song ||--o{ songArtist
artist ||--o{ songArtist

album ||--o{ albumArtist
artist ||--o{ albumArtist

song ||--o{ songComposer
composer ||--o{ songComposer

playlist ||--o{ playlistSong
song ||--o{ playlistSong

library ||--o{ libraryPlaylist
playlist ||--o{ libraryPlaylist

@enduml
```
