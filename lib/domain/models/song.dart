class Song {
  final int? databaseId;
  final String title;
  final Duration? duration;
  final int? trackNumber;
  final int? trackTotal;
  final int? diskNumber;
  final int? diskTotal;
  final int? year;
  final int? bpm;
  final String? comment;

  Song({
    this.databaseId,
    required this.title,
    this.duration,
    this.trackNumber,
    this.trackTotal,
    this.diskNumber,
    this.diskTotal,
    this.year,
    this.bpm,
    this.comment,
  });
}
