class Song {
  final String trackName;
  final String artistName;
  final String collectionName;
  final String artworkUrl;
  final String previewUrl;
  final int collectionId; // ID album untuk Halaman Album (UAS)
  final int trackNumber; // nomor urut lagu dalam album (UAS)
  final int trackTimeMillis; // durasi lagu dalam milidetik (UAS)
  final String releaseDate; // tanggal rilis ISO 8601 (UAS)
  final String genre; // genre utama (UAS)

  Song({
    required this.trackName,
    required this.artistName,
    required this.collectionName,
    required this.artworkUrl,
    required this.previewUrl,
    required this.collectionId,
    this.trackNumber = 0,
    this.trackTimeMillis = 0,
    this.releaseDate = '',
    this.genre = '-',
  });

  factory Song.fromJson(Map<String, dynamic> json) {
    return Song(
      trackName: json['trackName'] ?? 'Judul Tidak Diketahui',
      artistName: json['artistName'] ?? 'Artis Tidak Diketahui',
      collectionName: json['collectionName'] ?? 'Album Tidak Diketahui',
      artworkUrl: (json['artworkUrl100'] ?? 'https://via.placeholder.com/400')
          .replaceAll('100x100bb', '400x400bb'),
      previewUrl: json['previewUrl'] ?? '',
      collectionId: (json['collectionId'] as num?)?.toInt() ?? 0,
      trackNumber: (json['trackNumber'] as num?)?.toInt() ?? 0,
      trackTimeMillis: (json['trackTimeMillis'] as num?)?.toInt() ?? 0,
      releaseDate: json['releaseDate'] ?? '',
      genre: json['primaryGenreName'] ?? '-',
    );
  }

  /// Durasi dalam format menit:detik, misalnya 3:45
  String get durationText {
    final totalSeconds = trackTimeMillis ~/ 1000;
    final minutes = totalSeconds ~/ 60;
    final seconds = (totalSeconds % 60).toString().padLeft(2, '0');
    return '$minutes:$seconds';
  }

  /// Tahun rilis, misalnya 2019
  String get releaseYear =>
      releaseDate.length >= 4 ? releaseDate.substring(0, 4) : '-';
}