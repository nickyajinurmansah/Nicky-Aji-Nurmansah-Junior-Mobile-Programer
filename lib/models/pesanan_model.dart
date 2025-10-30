class Pesanan {
  final int? id;
  final String namaPelanggan;
  final String namaRoti;
  final double latitude;
  final double longitude;

  Pesanan({
    this.id,
    required this.namaPelanggan,
    required this.namaRoti,
    required this.latitude,
    required this.longitude,
  });

  Map<String, dynamic> toMap() => {
    'id': id,
    'namaPelanggan': namaPelanggan,
    'namaRoti': namaRoti,
    'latitude': latitude,
    'longitude': longitude,
  };

  factory Pesanan.fromMap(Map<String, dynamic> map) => Pesanan(
    id: map['id'],
    namaPelanggan: map['namaPelanggan'],
    namaRoti: map['namaRoti'],
    latitude: map['latitude'],
    longitude: map['longitude'],
  );
}
