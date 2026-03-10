// main.dart adalah titik awal (entry point) dari aplikasi Flutter.
import 'package:flutter/material.dart';
import 'pages/login_page.dart';

void main() {
  // Menjalankan aplikasi
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false, // Menghilangkan banner debug di kanan atas
      title: 'Aplikasi Game',
      theme: ThemeData(
        // Menyesuaikan tema warna dengan Biru Laut dan Putih
        primaryColor: const Color(0xFF006994), // Kode warna hex untuk Biru Laut (Sea Blue)
        scaffoldBackgroundColor: Colors.white, // Latar belakang utama putih
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF006994),
          primary: const Color(0xFF006994),
          secondary: Colors.lightBlueAccent,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF006994), // App bar warna biru laut
          foregroundColor: Colors.white, // Teks di app bar warna putih
        ),
        useMaterial3: true,
      ),
      // Set halaman pertama (initial route) ke LoginPage
      home: const LoginPage(),
    );
  }
}
