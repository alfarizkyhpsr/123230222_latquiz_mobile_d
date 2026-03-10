import 'package:flutter/material.dart';
import '../data/game_data.dart';
import '../models/game_model.dart';
import 'detail_page.dart';
import 'login_page.dart';

// HomePage adalah halaman utama setelah user berhasil login
class HomePage extends StatefulWidget {
  // Parameter untuk menerima username dari LoginPage
  final String username;

  const HomePage({super.key, required this.username});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // Controller untuk field pencarian
  final TextEditingController _searchController = TextEditingController();
  
  // List yang akan ditampilkan di layar (bisa original list atau hasil filter search)
  List<Game> _filteredGames = [];

  @override
  void initState() {
    super.initState();
    // Inisialisasi list di awal dengan semua data game dari dummyGameList
    _filteredGames = dummyGameList;
  }

  // Fungsi untuk memfilter list game berdasarkan judul atau genre
  void _filterGames(String query) {
    setState(() {
      if (query.isEmpty) {
        // Jika kotak pencarian kosong, kembalikan list ke aslinya
        _filteredGames = dummyGameList;
      } else {
        // Jika ada text, filter list berdasarkan query.
        // Konversi ke lower case agar pencarian bersifat case-insensitive
        _filteredGames = dummyGameList.where((game) {
          final titleLower = game.title.toLowerCase();
          final genreLower = game.genre.toLowerCase();
          final searchLower = query.toLowerCase();

          return titleLower.contains(searchLower) || genreLower.contains(searchLower);
        }).toList();
      }
    });
  }

  // Fungsi untuk logout
  void _logout() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const LoginPage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Home Page'),
        actions: [
          // Tombol logout berada di sisi kanan app bar
          IconButton(
            icon: const Icon(Icons.logout),
            tooltip: 'Logout',
            onPressed: _logout,
          )
        ],
      ),
      body: Column(
        children: [
          // Section Greeting (Menampilkan username)
          Container(
            padding: const EdgeInsets.all(16.0),
            color: const Color(0xFF006994).withOpacity(0.1), // Biru dengan opacity rendah supaya soft
            width: double.infinity,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Selamat Datang,',
                  style: TextStyle(fontSize: 16, color: Colors.grey),
                ),
                Text(
                  // Menampilkan value dari properti username
                  widget.username,
                  style: const TextStyle(
                    fontSize: 24, 
                    fontWeight: FontWeight.bold, 
                    color: Color(0xFF006994)
                  ),
                ),
              ],
            ),
          ),
          
          // Section Search Bar (TextField)
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              controller: _searchController,
              onChanged: _filterGames, // Panggil metode _filterGames setiap kali user mengetik
              decoration: InputDecoration(
                hintText: 'Cari game atau genre...',
                prefixIcon: const Icon(Icons.search, color: Color(0xFF006994)),
                // Tombol clear jika ada text (opsional agar UX lebih baik)
                suffixIcon: _searchController.text.isNotEmpty 
                    ? IconButton(
                        icon: const Icon(Icons.clear),
                        onPressed: () {
                          _searchController.clear();
                          _filterGames('');
                          FocusScope.of(context).unfocus(); // Sembunyikan keyboard
                        },
                      ) 
                    : null,
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                  borderSide: const BorderSide(color: Colors.grey),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                  borderSide: const BorderSide(color: Color(0xFF006994), width: 2),
                ),
                contentPadding: const EdgeInsets.symmetric(vertical: 0),
              ),
            ),
          ),

          // Section List Card (Menampilkan hasil dari filter)
          Expanded(
            // RefreshIndicator (opsional) untuk reset list ketika digeser dari atas
            child: _filteredGames.isEmpty
                ? const Center(
                    child: Text(
                      'Game tidak ditemukan',
                      style: TextStyle(fontSize: 16, color: Colors.grey),
                    ),
                  )
                : ListView.builder(
                    itemCount: _filteredGames.length,
                    itemBuilder: (context, index) {
                      final game = _filteredGames[index];
                      // Card untuk tiap game
                      return Card(
                        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        elevation: 4, // Memberikan efek bayangan agar tampak timbul
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        // InkWell menangani tap pada Card
                        child: InkWell(
                          borderRadius: BorderRadius.circular(12),
                          onTap: () {
                            // Navigasi ke DetailPage membawa data game yang ditekan
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => DetailPage(game: game),
                              ),
                            );
                          },
                          child: Padding(
                            padding: const EdgeInsets.all(12.0),
                            child: Row(
                              children: [
                                // Gambar Game disisi kiri
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(8),
                                  // Menggunakan Image.asset untuk me-load gambar dari path lokal (folder lib/assets)
                                  child: Image.asset(
                                    game.imageUrl,
                                    width: 80,
                                    height: 80,
                                    // Menggunakan BoxFit.contain agar logo terlihat utuh dan tidak terpotong
                                    fit: BoxFit.contain,
                                    errorBuilder: (context, error, stackTrace) =>
                                        Container(
                                          width: 80,
                                          height: 80,
                                          color: Colors.grey.shade300,
                                          child: const Icon(Icons.image_not_supported),
                                        ),
                                  ),
                                ),
                                const SizedBox(width: 16),
                                
                                // Informasi highlight (Tengah - Kanan)
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        game.title,
                                        style: const TextStyle(
                                          fontSize: 18,
                                          fontWeight: FontWeight.bold,
                                        ),
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis, // Terpotong dengan "..." jika melebihi ruang
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        game.genre,
                                        style: const TextStyle(
                                          fontSize: 14,
                                          color: Color(0xFF006994),
                                        ),
                                      ),
                                      const SizedBox(height: 4),
                                      Row(
                                        children: [
                                          const Icon(Icons.star, color: Colors.amber, size: 16),
                                          const SizedBox(width: 4),
                                          Text(
                                            game.rating.toString(),
                                            style: const TextStyle(fontWeight: FontWeight.bold),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                                // Icon penunjuk arah dikanan
                                const Icon(Icons.arrow_forward_ios, color: Colors.grey, size: 16),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
