import 'package:flutter/material.dart';
import '../models/song_model.dart';
import '../services/api_service.dart';
import 'detail_page.dart';
import 'about_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final ApiService _apiService = ApiService();
  late Future<List<Song>> _songsFuture;

  final TextEditingController _searchController = TextEditingController();
  String _lastQuery = 'Coldplay';

  // UAS: daftar pintasan pencarian untuk menu Drawer
  final List<Map<String, dynamic>> _quickCategories = [
    {'label': 'Pop', 'icon': Icons.star},
    {'label': 'Rock', 'icon': Icons.electric_bolt},
    {'label': 'Jazz', 'icon': Icons.piano},
    {'label': 'Hip Hop', 'icon': Icons.mic},
    {'label': 'K-Pop', 'icon': Icons.favorite},
  ];

  @override
  void initState() {
    super.initState();
    _songsFuture = _apiService.fetchSongs(_lastQuery);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _searchMusic() {
    final query = _searchController.text.trim();
    if (query.isNotEmpty) {
      setState(() {
        _lastQuery = query;
        _songsFuture = _apiService.fetchSongs(query);
      });
    }
  }

  // Mengulang pencarian terakhir (tombol Coba Lagi)
  void _retry() {
    setState(() {
      _songsFuture = _apiService.fetchSongs(_lastQuery);
    });
  }

  // UAS: pencarian dari menu Drawer
  void _searchByCategory(String keyword) {
    Navigator.pop(context); // tutup Drawer
    _searchController.text = keyword;
    setState(() {
      _lastQuery = keyword;
      _songsFuture = _apiService.fetchSongs(keyword);
    });
  }

  // UAS: Drawer (menu 3 garis)
  Widget _buildDrawer() {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          const DrawerHeader(
            decoration: BoxDecoration(color: Colors.indigo),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.library_music, size: 48, color: Colors.white),
                SizedBox(height: 8),
                Text(
                  'Eksplorasi Musik',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          ListTile(
            leading: const Icon(Icons.home, color: Colors.indigo),
            title: const Text('Beranda'),
            onTap: () => _searchByCategory('Coldplay'),
          ),
          const Divider(),
          const Padding(
            padding: EdgeInsets.fromLTRB(16, 8, 16, 4),
            child: Text('Jelajahi Genre', style: TextStyle(color: Colors.grey)),
          ),
          ..._quickCategories.map(
                (c) => ListTile(
              leading: Icon(c['icon'] as IconData, color: Colors.indigo),
              title: Text(c['label'] as String),
              onTap: () => _searchByCategory(c['label'] as String),
            ),
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.info_outline, color: Colors.indigo),
            title: const Text('Tentang Aplikasi'),
            onTap: () {
              Navigator.pop(context); // tutup Drawer dulu
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const AboutPage()),
              );
            },
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      drawer: _buildDrawer(), // ikon 3 garis muncul otomatis di AppBar
      appBar: AppBar(
        title: const Text(
          'Eksplorasi Musik',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            color: Colors.indigo,
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _searchController,
                    style: const TextStyle(color: Colors.black),
                    decoration: InputDecoration(
                      hintText: 'Cari artis atau lagu...',
                      filled: true,
                      fillColor: Colors.white,
                      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 0),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(30),
                        borderSide: BorderSide.none,
                      ),
                    ),
                    onSubmitted: (_) => _searchMusic(),
                  ),
                ),
                const SizedBox(width: 12),
                CircleAvatar(
                  backgroundColor: Colors.white,
                  child: IconButton(
                    icon: const Icon(Icons.search, color: Colors.indigo),
                    onPressed: _searchMusic,
                  ),
                ),
              ],
            ),
          ),

          Expanded(
            child: FutureBuilder<List<Song>>(
              future: _songsFuture,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }
                else if (snapshot.hasError) {
                  return Center(
                    child: Padding(
                      padding: const EdgeInsets.all(20.0),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(Icons.error_outline, size: 60, color: Colors.red),
                          const SizedBox(height: 16),
                          Text(
                            snapshot.error.toString().replaceFirst('Exception: ', ''),
                            textAlign: TextAlign.center,
                            style: const TextStyle(color: Colors.red),
                          ),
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
                else if (snapshot.hasData) {
                  final songs = snapshot.data!;

                  if (songs.isEmpty) {
                    return const Center(
                      child: Text('Tidak ada hasil yang ditemukan.'),
                    );
                  }

                  return ListView.builder(
                    padding: const EdgeInsets.all(12),
                    itemCount: songs.length,
                    itemBuilder: (context, index) {
                      final song = songs[index];
                      return Card(
                        margin: const EdgeInsets.only(bottom: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: ListTile(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => DetailPage(song: song),
                              ),
                            );
                          },
                          contentPadding: const EdgeInsets.all(12),
                          leading: ClipRRect(
                            borderRadius: BorderRadius.circular(8),
                            child: Image.network(
                              song.artworkUrl,
                              width: 60,
                              height: 60,
                              fit: BoxFit.cover,
                            ),
                          ),
                          title: Text(
                            song.trackName,
                            style: const TextStyle(fontWeight: FontWeight.bold),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          subtitle: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const SizedBox(height: 4),
                              Text(song.artistName, style: TextStyle(color: Colors.grey[700])),
                              const SizedBox(height: 4),
                              Text(
                                song.collectionName,
                                style: const TextStyle(fontSize: 12, color: Colors.indigo),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  );
                }

                return const Center(child: Text('Mulai pencarian.'));
              },
            ),
          ),
        ],
      ),
    );
  }
}