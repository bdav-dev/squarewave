# Database Schema (ERD)

```PlantUML
@startuml

hide circle

entity "Song" as song {
    * id: INT
    --
    title: VARCHAR
    duration_in_seconds: nullable INT
    track_number: nullable INT
    track_total: nullable INT
    disk_number: nullable INT
    disk_total: nullable INT
    year: nullable INT
    bpm: nullable INT
    comment: nullable VARCHAR
    cover_art: nullable FILE_REF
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
    image: nullable FILE_REF
}

entity "Genre" as genre {
    * id: INT
    --
    name: VARCHAR
}

entity "Playlist" as playlist {
    * id: INT
    --
    name: VARCHAR
    cover_art: nullable FILE_REF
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
    role: (MAIN | COMPOSER)
}

entity "AlbumArtist" as albumArtist {
    * album_id: INT <<FK>>
    * artist_id: INT <<FK>>
    --
    position: INT
}

entity "SongGenre" as songGenre {
    * song_id: INT <<FK>>
    * genre_id: INT <<FK>>
    --
    position: INT
}

entity "PlaylistSong" as playlistSong {
    * id: INT
    playlist_id: INT <<FK>>
    song_id: INT <<FK>>
    --
    position: INT
}

album |o--|{ song: contains

library }|--o{ song: contains
library ||--o{ playlist: contains

song ||--o{ songArtist
artist ||--o{ songArtist

album ||--o{ albumArtist
artist ||--o{ albumArtist

song ||--o{ songGenre
genre ||--o{ songGenre

playlist ||--o{ playlistSong
song ||--o{ playlistSong

@enduml
```
