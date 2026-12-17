import 'package:flutter/material.dart';
import '../models/song_model.dart';
import '../services/api_service.dart';
import 'detail_page.dart';

class AlbumPage extends StatefulWidget {
  final Song song; // lagu asal, dipakai untuk data album
  const AlbumPage({super.key, required this.song});

  @override
  State<AlbumPage> createState() => _AlbumPageState();
}

class _AlbumPageState extends State<AlbumPage> {
  final ApiService _apiService = ApiService();
  late Future<List<Song>> _albumFuture;

  @override
  void initState() {
    super.initState();
    _albumFuture = _apiService.fetchAlbumSongs(widget.song.collectionId);
  }

  void _retry() {
    setState(() {
      _albumFuture = _apiService.fetchAlbumSongs(widget.song.collectionId);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text('Detail Album'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: FutureBuilder<List<Song>>(
        future: _albumFuture,
        builder: (context, snapshot) {
          // Loading
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          // Error
          if (snapshot.hasError) {
            final message =
            snapshot.error.toString().replaceFirst('Exception: ', '');
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.error_outline, size: 60, color: Colors.red),
                    const SizedBox(height: 16),
                    Text(message, textAlign: TextAlign.center),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: _retry,
                      child: const Text('Coba Lagi'),
                    ),
                  ],
                ),
              ),
            );
          }

          // Success
          final songs = snapshot.data ?? [];
          if (songs.isEmpty) {
            return const Center(child: Text('Lagu di album ini tidak ditemukan.'));
          }

          return ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: songs.length + 1, // +1 untuk bagian header
            itemBuilder: (context, index) {
              if (index == 0) return _buildHeader(songs);

              final song = songs[index - 1];
              return Card(
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor: Colors.indigo,
                    foregroundColor: Colors.white,
                    child: Text('$index'),
                  ),
                  title: Text(
                    song.trackName,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  subtitle: Text(song.artistName),
                  trailing: Text(
                    song.durationText,
                    style: TextStyle(color: Colors.grey[700]),
                  ),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            DetailPage(song: song, fromAlbum: true),
                      ),
                    );
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }

  // Header berisi hasil pengolahan data: jumlah lagu, total durasi, tahun, genre
  Widget _buildHeader(List<Song> songs) {
    final totalMillis = songs.fold<int>(0, (sum, s) => sum + s.trackTimeMillis);
    final totalMinutes = (totalMillis / 60000).round();
    final first = songs.first;

    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Image.network(
              widget.song.artworkUrl,
              width: 180,
              height: 180,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => Container(
                width: 180,
                height: 180,
                color: Colors.grey[300],
                child: const Icon(Icons.album, size: 60, color: Colors.grey),
              ),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            widget.song.collectionName,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 4),
          Text(widget.song.artistName, style: TextStyle(color: Colors.grey[700])),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 4,
            alignment: WrapAlignment.center,
            children: [
              Chip(label: Text('${songs.length} lagu')),
              Chip(label: Text('$totalMinutes menit')),
              Chip(label: Text(first.releaseYear)),
              Chip(label: Text(first.genre)),
            ],
          ),
        ],
      ),
    );
  }
}