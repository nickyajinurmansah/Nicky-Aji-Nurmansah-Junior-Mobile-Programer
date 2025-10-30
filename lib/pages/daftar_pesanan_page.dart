import 'package:flutter/material.dart';
import '../db/database_helper.dart';

class DaftarPesananPage extends StatefulWidget {
  const DaftarPesananPage({super.key});

  @override
  State<DaftarPesananPage> createState() => _DaftarPesananPageState();
}

class _DaftarPesananPageState extends State<DaftarPesananPage> {
  List<Map<String, dynamic>> pesananList = [];

  @override
  void initState() {
    super.initState();
    _loadPesanan();
  }

  /// 🔹 Ambil data pesanan dari database
  Future<void> _loadPesanan() async {
    final db = await DatabaseHelper.instance.database;
    final data = await db.query('pesanan', orderBy: 'id DESC');
    setState(() => pesananList = data);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Daftar Pesanan')),
      body: pesananList.isEmpty
          ? const Center(child: Text('Belum ada pesanan.'))
          : ListView.builder(
        itemCount: pesananList.length,
        itemBuilder: (context, index) {
          final pesanan = pesananList[index];
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            elevation: 3,
            child: ListTile(
              leading: const Icon(Icons.local_cafe, color: Colors.brown),
              title: Text(pesanan['nama_roti']),
              subtitle: Text(
                "Pelanggan: ${pesanan['nama_pelanggan']}\n"
                    "Harga: Rp${pesanan['harga_roti']}\n"
                    "Lokasi: (${pesanan['latitude']}, ${pesanan['longitude']})",
              ),
            ),
          );
        },
      ),
    );
  }
}
