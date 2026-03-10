import 'package:flutter/material.dart';
import 'home_page.dart';

// LoginPage adalah halaman awal untuk pengguna masuk
// Dibuat menjadi StatefulWidget karena ada perubahan state pada UI (visibilitas password & pesan error)
class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  // Controller untuk membaca inputan dari TextField username dan password
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  // Variabel state untuk visibilitas password
  bool _isPasswordVisible = false;

  // Variabel untuk menyimpan pesan error
  String _errorMessage = '';

  // Fungsi untuk validasi login
  void _login() {
    String username = _usernameController.text;
    String password = _passwordController.text;

    // Reset pesan error setiap kali menekan login
    setState(() {
      _errorMessage = '';
    });

    // Validasi 1: Tidak boleh kosong
    if (username.isEmpty || password.isEmpty) {
      setState(() {
        _errorMessage = 'Username dan password tidak boleh kosong!';
      });
      return; // Hentikan fungsi jika kosong
    }

    // Validasi 2: Username dan Password harus sesuai
    // Ganti 'alfa' dengan nama panggilan kalian dan '123' dengan 3 digit NIM
    if (username.toLowerCase() == 'alfa' && password == '222') {
      // Jika berhasil, pindah ke HomePage dan bawa data username
      // Menggunakan pushReplacement agar user tidak bisa kembali (back) ke halaman login dari home
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => HomePage(username: username)),
      );
    } else {
      // Jika gagal
      setState(() {
        _errorMessage = 'Username atau password salah!';
      });
    }
  }

  @override
  // Membersihkan controller ketika widget dihancurkan untuk mencegah memory leak
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Scaffold menyediakan struktur dasar halaman material
    return Scaffold(
      appBar: AppBar(title: const Text('Login'), centerTitle: true),
      // SafeArea memastikan konten UI tidak tertutup notch atau status bar
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            // Agar tidak error overflow jika keyboard muncul
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Ikon aplikasi
                const Icon(
                  Icons.sports_esports, // Ikon game
                  size: 100,
                  color: Color(0xFF006994), // Warna biru laut
                ),
                const SizedBox(height: 32),

                // Pesan Error (jika ada)
                if (_errorMessage.isNotEmpty)
                  Container(
                    padding: const EdgeInsets.all(12),
                    margin: const EdgeInsets.only(bottom: 16),
                    decoration: BoxDecoration(
                      color: Colors.red.shade100,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: Colors.red),
                    ),
                    child: Text(
                      _errorMessage,
                      style: const TextStyle(
                        color: Colors.red,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),

                // Input field Username
                TextField(
                  controller: _usernameController,
                  decoration: InputDecoration(
                    labelText: 'Username',
                    prefixIcon: const Icon(Icons.person),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    // Warna outline saat dipilih
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(
                        color: Color(0xFF006994),
                        width: 2,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 16),

                // Input field Password
                TextField(
                  controller: _passwordController,
                  obscureText:
                      !_isPasswordVisible, // Menyembunyikan text saat false
                  decoration: InputDecoration(
                    labelText: 'Password',
                    prefixIcon: const Icon(Icons.lock),
                    suffixIcon: IconButton(
                      icon: Icon(
                        // Mengatur ikon berdasarkan visibilitas password
                        _isPasswordVisible
                            ? Icons.visibility
                            : Icons.visibility_off,
                      ),
                      onPressed: () {
                        // Mengubah state visibilitas saat ikon ditekan
                        setState(() {
                          _isPasswordVisible = !_isPasswordVisible;
                        });
                      },
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(
                        color: Color(0xFF006994),
                        width: 2,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 32),

                // Tombol Login
                ElevatedButton(
                  onPressed: _login,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF006994), // Biru laut
                    foregroundColor: Colors.white, // Teks putih
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    elevation: 5,
                  ),
                  child: const Text(
                    'LOGIN',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
