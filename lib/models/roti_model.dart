class Roti {
  final int? id;
  final String nama;
  final double harga;

  Roti({this.id, required this.nama, required this.harga});

  Map<String, dynamic> toMap() => {'id': id, 'nama': nama, 'harga': harga};

  factory Roti.fromMap(Map<String, dynamic> map) =>
      Roti(id: map['id'], nama: map['nama'], harga: map['harga']);
}
