import 'package:flutter/material.dart';
import '../db/database_helper.dart';
import '../services/location_service.dart';

class TambahPesananPage extends StatefulWidget {
  const TambahPesananPage({super.key});

  @override
  State<TambahPesananPage> createState() => _TambahPesananPageState();
}

class _TambahPesananPageState extends State<TambahPesananPage> {
  final _namaController = TextEditingController();
  String? _rotiDipilih;
  List<Map<String, dynamic>> rotiList = [];

  @override
  void initState() {
    super.initState();
    _loadRoti();
  }

  /// 🔹 Ambil data daftar roti dari tabel 'roti'
  Future<void> _loadRoti() async {
    final db = await DatabaseHelper.instance.database;
    final data = await db.query('roti');
    setState(() => rotiList = data);
  }

  /// 🔹 Fungsi untuk menyimpan pesanan ke database SQLite
  Future<void> _simpanPesanan() async {
    // Validasi input
    if (_namaController.text.isEmpty || _rotiDipilih == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Lengkapi semua data!')),
      );
      return;
    }

    try {
      // Ambil data roti yang dipilih (untuk ambil harga)
      final roti = rotiList.firstWhere(
            (r) => r['nama'] == _rotiDipilih,
        orElse: () => {},
      );

      // Ambil lokasi pengguna (pakai LocationService)
      final posisi = await LocationService().getCurrentLocation();

      // Siapkan data untuk disimpan
      final dataPesanan = {
        'nama_pelanggan': _namaController.text,
        'nama_roti': _rotiDipilih,
        'harga_roti': roti['harga'] ?? 0,
        'latitude': posisi.latitude,
        'longitude': posisi.longitude,
      };

      // Simpan ke tabel 'pesanan'
      final db = await DatabaseHelper.instance.database;
      await db.insert('pesanan', dataPesanan);

      // Notifikasi sukses
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Pesanan berhasil disimpan!')),
      );

      // Kembali ke halaman daftar pesanan
      if (mounted) {
        Navigator.pushReplacementNamed(context, '/daftarPesanan');
      }
    } catch (e) {
      // Tangani error (misalnya tabel belum ada)
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Gagal menyimpan pesanan: $e')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Pesan Roti')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            /// 🔹 Input Nama Pelanggan
            TextField(
              controller: _namaController,
              decoration: const InputDecoration(
                labelText: 'Nama Pelanggan',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),

            /// 🔹 Dropdown Pilihan Roti
            DropdownButtonFormField<String>(
              value: _rotiDipilih,
              decoration: const InputDecoration(
                labelText: 'Pilih Roti',
                border: OutlineInputBorder(),
              ),
              items: rotiList.map<DropdownMenuItem<String>>((r) {
                return DropdownMenuItem<String>(
                  value: r['nama'],
                  child: Text("${r['nama']} - Rp${r['harga']}"),
                );
              }).toList(),
              onChanged: (value) => setState(() => _rotiDipilih = value),
            ),

            const SizedBox(height: 24),

            /// 🔹 Tombol Simpan
            ElevatedButton.icon(
              onPressed: _simpanPesanan,
              icon: const Icon(Icons.save),
              label: const Text('Simpan Pesanan'),
              style: ElevatedButton.styleFrom(
                minimumSize: const Size.fromHeight(48),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
