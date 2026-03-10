import 'package:flutter/material.dart';
import '../models/game_model.dart';
// import 'package:url_launcher/url_launcher.dart'; // Jika ingin membuka browser

// DetailPage menerima sebuah objek game untuk ditampilkan
class DetailPage extends StatefulWidget {
  final Game game;

  const DetailPage({super.key, required this.game});

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  // State untuk melacak apakah post di-like oleh user
  bool _isLiked = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        // Tombol back secara default sudah disediakan AppBar jika dipanggil via Navigator.push
        // Namun teks judul AppBar bisa disesuaikan.
        title: Text(widget.game.title),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Bagian Header Image
            Stack(
              children: [
                Container(
                  width: double.infinity,
                  height: 250, // Image cover mengambil space yang lebih besar
                  decoration: BoxDecoration(
                    color: Colors.grey.shade200,
                  ),
                  // Menggunakan Image.asset untuk me-load gambar logo lokal
                  child: Image.asset(
                    widget.game.imageUrl,
                    // Menggunakan BoxFit.contain untuk logo agar terlihat proporsional dan utuh
                    fit: BoxFit.contain,
                    errorBuilder: (context, error, stackTrace) =>
                        const Center(child: Icon(Icons.image_not_supported, size: 50)),
                  ),
                ),
                // Efek gradient sederhana di bawah gambar agar text terlihat jika ada over
                Positioned(
                  bottom: 0,
                  left: 0,
                  right: 0,
                  child: Container(
                    height: 50,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.bottomCenter,
                        end: Alignment.topCenter,
                        colors: [
                          Colors.black.withOpacity(0.5),
                          Colors.transparent,
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
            
            // Bagian Informasi
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Row berisi Judul dan Tombol Like
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          widget.game.title,
                          style: const TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF006994),
                          ),
                        ),
                      ),
                      // Tombol Like (berinteraksi)
                      IconButton(
                        onPressed: () {
                          // Toggle state _isLiked saat ditekan
                          setState(() {
                            _isLiked = !_isLiked;
                          });
                          
                          // Menampilkan feedback melalui Snackbar (opsional)
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                _isLiked ? 'Menyukai Game ini!' : 'Batal menyukai.',
                              ),
                              duration: const Duration(seconds: 1),
                              behavior: SnackBarBehavior.floating,
                            ),
                          );
                        },
                        icon: Icon(
                          _isLiked ? Icons.favorite : Icons.favorite_border,
                          color: _isLiked ? Colors.red : Colors.grey,
                          size: 32,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),

                  // Genre dan Rating
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          color: const Color(0xFF006994).withOpacity(0.1),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: const Color(0xFF006994)),
                        ),
                        child: Text(
                          widget.game.genre,
                          style: const TextStyle(
                            color: Color(0xFF006994),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Row(
                        children: [
                          const Icon(Icons.star, color: Colors.amber, size: 20),
                          const SizedBox(width: 4),
                          Text(
                            '${widget.game.rating} / 5.0',
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  
                  const SizedBox(height: 24),
                  
                  // Deskripsi
                  const Text(
                    'Deskripsi',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    widget.game.description,
                    style: const TextStyle(
                      fontSize: 16,
                      height: 1.5, // Mengatur tinggi antar baris kalimat agar nyaman dibaca
                      color: Colors.black87,
                    ),
                    textAlign: TextAlign.justify,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      // Tombol aksi di bawah (misal tombol mainkan, beli, dll) jika dibutuhkan
      // bottomNavigationBar: ...
    );
  }
}
