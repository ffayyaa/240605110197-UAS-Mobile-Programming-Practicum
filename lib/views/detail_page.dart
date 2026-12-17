import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';
import '../models/song_model.dart';
import 'album_page.dart';

class DetailPage extends StatefulWidget {
  final Song song;
  final bool fromAlbum; // true jika dibuka dari Halaman Album (UAS)
  const DetailPage({super.key, required this.song, this.fromAlbum = false});

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  final AudioPlayer _audioPlayer = AudioPlayer();
  bool isPlaying = false;

  @override
  void initState() {
    super.initState();
    // Kembalikan ikon ke "play" saat preview selesai
    _audioPlayer.onPlayerComplete.listen((_) {
      if (mounted) setState(() => isPlaying = false);
    });
  }

  @override
  void dispose() {
    _audioPlayer.dispose();
    super.dispose();
  }

  void _togglePlay() async {
    try {
      if (isPlaying) {
        await _audioPlayer.pause();
      } else if (widget.song.previewUrl.isNotEmpty) {
        await _audioPlayer.play(UrlSource(widget.song.previewUrl));
      }
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Audio tidak dapat diputar. Periksa koneksi internet.')),
      );
      return;
    }
    if (!mounted) return;
    setState(() {
      isPlaying = !isPlaying;
    });
  }

  // UAS: pindah ke Halaman Album
  void _openAlbum() async {
    // Hentikan audio dulu agar tidak bunyi di halaman lain
    await _audioPlayer.stop();
    if (!mounted) return;
    setState(() => isPlaying = false);
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => AlbumPage(song: widget.song),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Sedang Diputar'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(vertical: 20),
          child: Column(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Image.network(
                  widget.song.artworkUrl,
                  width: 300,
                  height: 300,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => Container(
                    width: 300,
                    height: 300,
                    color: Colors.grey[300],
                    child: const Icon(Icons.album, size: 80, color: Colors.grey),
                  ),
                ),
              ),
              const SizedBox(height: 30),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Text(
                  widget.song.trackName,
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                widget.song.artistName,
                style: TextStyle(fontSize: 18, color: Colors.grey[700]),
              ),
              const SizedBox(height: 30),
              IconButton(
                iconSize: 80,
                color: Colors.indigo,
                icon: Icon(isPlaying ? Icons.pause_circle_filled : Icons.play_circle_fill),
                onPressed: widget.song.previewUrl.isNotEmpty ? _togglePlay : null,
              ),
              if (widget.song.previewUrl.isEmpty)
                const Padding(
                  padding: EdgeInsets.only(top: 10),
                  child: Text('Preview audio tidak tersedia', style: TextStyle(color: Colors.red)),
                ),
              // Tombol disembunyikan jika sudah berada di alur Halaman Album
              if (!widget.fromAlbum) ...[
                const SizedBox(height: 20),
                OutlinedButton.icon(
                  icon: const Icon(Icons.album),
                  label: const Text('Lihat Album'),
                  onPressed: widget.song.collectionId != 0 ? _openAlbum : null,
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}