import 'package:material_ui/material_ui.dart' hide NavigationBar;
import 'package:squarewave/ui/albums/views/albums_view.dart';
import 'package:squarewave/ui/artists/views/artists_view.dart';
import 'package:squarewave/ui/genres/views/genres_view.dart';
import 'package:squarewave/ui/layout/widgets/navigation_bar.dart';
import 'package:squarewave/ui/layout/models/view_item.dart';
import 'package:squarewave/ui/songs/songs_view.dart';

class SquarewaveApp extends StatelessWidget {
  static const Color seedColor = Colors.blueAccent;

  const SquarewaveApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Squarewave',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: seedColor),
      ),
      darkTheme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: seedColor,
          brightness: Brightness.dark,
        ),
      ),
      themeMode: ThemeMode.system,
      home: const Home(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  ViewItem selectedViewItem = ViewItem.albums;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          NavigationBar(
            selected: selectedViewItem,
            onSelected: (item) => setState(() => selectedViewItem = item),
          ),
          Expanded(
            child: Padding(
              padding: const .all(10),
              child: IndexedStack(
                index: selectedViewItem.index,
                children: [
                  for (final viewItem in ViewItem.values)
                    switch (viewItem) {
                      ViewItem.songs => const SongsView(),
                      ViewItem.albums => const AlbumsView(),
                      ViewItem.artists => const ArtistsView(),
                      ViewItem.genres => const GenresView(),
                    },
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
