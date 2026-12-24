class Song {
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
