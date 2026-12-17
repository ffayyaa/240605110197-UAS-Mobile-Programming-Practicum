import 'package:flutter_test/flutter_test.dart';
// Catatan: "uts_mobile_music" adalah nama package pada pubspec.yaml (baris name:)
import 'package:uts_mobile_music/models/song_model.dart';

void main() {
  group('Song.fromJson', () {
    test('mengonversi JSON lengkap menjadi objek Song', () {
      final song = Song.fromJson({
        'trackName': 'Yellow',
        'artistName': 'Coldplay',
        'collectionName': 'Parachutes',
        'artworkUrl100': 'https://example.com/art/100x100bb.jpg',
        'previewUrl': 'https://example.com/preview.m4a',
        'collectionId': 123,
        'trackNumber': 5,
        'trackTimeMillis': 269000,
        'releaseDate': '2000-07-10T07:00:00Z',
        'primaryGenreName': 'Alternative',
      });

      expect(song.trackName, 'Yellow');
      expect(song.artistName, 'Coldplay');
      expect(song.collectionId, 123);
      expect(song.trackNumber, 5);
      expect(song.artworkUrl, 'https://example.com/art/400x400bb.jpg');
      expect(song.genre, 'Alternative');
    });

    test('memakai nilai bawaan jika data kosong', () {
      final song = Song.fromJson({});

      expect(song.trackName, 'Judul Tidak Diketahui');
      expect(song.previewUrl, '');
      expect(song.collectionId, 0);
    });

    test('durationText dan releaseYear diformat dengan benar', () {
      final song = Song.fromJson({
        'trackTimeMillis': 269000,
        'releaseDate': '2000-07-10T07:00:00Z',
      });

      expect(song.durationText, '4:29');
      expect(song.releaseYear, '2000');
    });
  });
}