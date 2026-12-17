import 'package:flutter/material.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text('Tentang Aplikasi'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Icon(Icons.library_music, size: 80, color: Colors.indigo),
          const SizedBox(height: 12),
          const Text(
            'Eksplorasi Musik',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 4),
          Text(
            'Versi UAS 1.0',
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.grey[700]),
          ),
          const SizedBox(height: 24),
          const Card(
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Text(
                'Aplikasi untuk mencari lagu, artis, dan album menggunakan iTunes Search API, '
                    'lengkap dengan pemutar sampel audio 30 detik dan daftar lagu dalam satu album.',
              ),
            ),
          ),
          const Card(
            child: ListTile(
              leading: Icon(Icons.person, color: Colors.indigo),
              title: Text('Farah Aufa Huwaidah'),
              subtitle: Text('NIM 240605110197 - Kelas C'),
            ),
          ),
          const Card(
            child: ListTile(
              leading: Icon(Icons.school, color: Colors.indigo),
              title: Text('Pemrograman Mobile'),
              subtitle: Text('Teknik Informatika, UIN Maulana Malik Ibrahim Malang'),
            ),
          ),
          const Card(
            child: ListTile(
              leading: Icon(Icons.code, color: Colors.indigo),
              title: Text('Teknologi'),
              subtitle: Text('Flutter, Dart, package http dan audioplayers'),
            ),
          ),
        ],
      ),
    );
  }
}