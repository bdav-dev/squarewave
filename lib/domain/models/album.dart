class Album {
  final int? databaseId;
  final String title;
  final bool isCompilation;

  Album({
    this.databaseId,
    required this.title,
    this.isCompilation = false,
  });
}
