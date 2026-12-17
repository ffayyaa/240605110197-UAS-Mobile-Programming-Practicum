import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/song_model.dart';

class ApiService {
  // Mengirim request GET. Kegagalan jaringan diubah menjadi pesan yang jelas.
  Future<http.Response> _get(Uri url) async {
    try {
      return await http.get(url).timeout(const Duration(seconds: 15));
    } catch (_) {
      throw Exception('Tidak dapat terhubung ke server. Periksa koneksi internet.');
    }
  }

  Future<List<Song>> fetchSongs(String query) async {
    final Uri url = Uri.https('itunes.apple.com', '/search', {
      'term': query,
      'entity': 'song',
      'limit': '25',
    });

    final response = await _get(url);

    if (response.statusCode != 200) {
      throw Exception('Gagal memuat data (kode ${response.statusCode}).');
    }

    final Map<String, dynamic> data = json.decode(response.body);
    final List<dynamic> results = data['results'];
    return results.map((item) => Song.fromJson(item)).toList();
  }

  // UAS: mengambil semua lagu dalam satu album
  Future<List<Song>> fetchAlbumSongs(int collectionId) async {
    final Uri url = Uri.https('itunes.apple.com', '/lookup', {
      'id': '$collectionId',
      'entity': 'song',
      'limit': '200',
    });

    final response = await _get(url);

    if (response.statusCode != 200) {
      throw Exception('Gagal memuat album (kode ${response.statusCode}).');
    }

    final Map<String, dynamic> data = json.decode(response.body);
    final List<dynamic> results = data['results'];

    // Item pertama adalah data album, jadi hanya item lagu yang diambil
    final songs = results
        .where((item) => item['wrapperType'] == 'track' && item['kind'] == 'song')
        .map((item) => Song.fromJson(item))
        .toList();

    // Urutkan berdasarkan nomor lagu dalam album
    songs.sort((a, b) => a.trackNumber.compareTo(b.trackNumber));
    return songs;
  }
}