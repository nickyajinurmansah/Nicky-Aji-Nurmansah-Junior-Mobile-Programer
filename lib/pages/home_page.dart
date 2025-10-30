import 'package:flutter/material.dart';
import 'tambah_pesanan_page.dart';
import 'daftar_pesanan_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Roti O Lempuyangan'),
        backgroundColor: Colors.brown[400],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.bakery_dining, size: 100, color: Colors.brown[300]),
            const SizedBox(height: 10),
            const Text(
              'Selamat datang di Aplikasi Pemesanan Roti!',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 18),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        label: const Text('Pesan Roti'),
        icon: const Icon(Icons.add),
        onPressed: () {
          Navigator.push(context,
              MaterialPageRoute(builder: (_) => const TambahPesananPage()));
        },
      ),
      bottomNavigationBar: BottomAppBar(
        color: Colors.brown[100],
        child: TextButton.icon(
          onPressed: () {
            Navigator.push(context,
                MaterialPageRoute(builder: (_) => const DaftarPesananPage()));
          },
          icon: const Icon(Icons.list, color: Colors.brown),
          label: const Text('Lihat Daftar Pesanan',
              style: TextStyle(color: Colors.brown)),
        ),
      ),
    );
  }
}
