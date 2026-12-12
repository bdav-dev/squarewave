import 'package:material_ui/material_ui.dart';

enum ViewItem {
  songs(Icons.music_note_rounded, "Songs"),
  albums(Icons.library_music_rounded, "Albums"),
  artists(Icons.person_rounded, "Artists"),
  genres(Icons.music_video_rounded, "Genres");

  const ViewItem(this.iconData, this.title);
  final IconData iconData;
  final String title;
}

