import 'package:flutter/material.dart';
import 'pages/home_page.dart';
import 'pages/tambah_pesanan_page.dart';
import 'pages/daftar_pesanan_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Aplikasi Pemesanan Roti',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.brown,
        useMaterial3: true,
      ),

      // 🔹 Halaman utama saat aplikasi dibuka
      home: const HomePage(),

      // 🔹 Daftar route untuk navigasi antar halaman
      routes: {
        '/home': (context) => const HomePage(),
        '/tambahPesanan': (context) => const TambahPesananPage(),
        '/daftarPesanan': (context) => const DaftarPesananPage(),
      },
    );
  }
}
