class Pendaftaran {
  final int? id;
  final String kode;
  final String tanggal; // format ISO8601
  final String nama;
  final String whatsapp;
  final int usia;
  final String program;
  final String alamat;
  final String jadwal;
  final String metodeBayar;
  final String items; // ringkasan paket, satu baris per paket
  final int total;
  final String status;

  const Pendaftaran({
    this.id,
    required this.kode,
    required this.tanggal,
    required this.nama,
    required this.whatsapp,
    required this.usia,
    required this.program,
    required this.alamat,
    required this.jadwal,
    required this.metodeBayar,
    required this.items,
    required this.total,
    required this.status,
  });

  // objek -> Map (untuk disimpan ke SQLite)
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'kode': kode,
      'tanggal': tanggal,
      'nama': nama,
      'whatsapp': whatsapp,
      'usia': usia,
      'program': program,
      'alamat': alamat,
      'jadwal': jadwal,
      'metode_bayar': metodeBayar,
      'items': items,
      'total': total,
      'status': status,
    };
  }

  // Map (dari SQLite) -> objek
  factory Pendaftaran.fromMap(Map<String, dynamic> map) {
    return Pendaftaran(
      id: map['id'] as int?,
      kode: map['kode'] as String,
      tanggal: map['tanggal'] as String,
      nama: map['nama'] as String,
      whatsapp: map['whatsapp'] as String,
      usia: map['usia'] as int,
      program: map['program'] as String,
      alamat: map['alamat'] as String,
      jadwal: map['jadwal'] as String,
      metodeBayar: map['metode_bayar'] as String,
      items: map['items'] as String,
      total: map['total'] as int,
      status: map['status'] as String,
    );
  }

  // Salinan dengan data yang diubah (dipakai saat fitur Ubah)
  Pendaftaran copyWith({
    String? nama,
    String? whatsapp,
    String? alamat,
    String? jadwal,
  }) {
    return Pendaftaran(
      id: id,
      kode: kode,
      tanggal: tanggal,
      nama: nama ?? this.nama,
      whatsapp: whatsapp ?? this.whatsapp,
      usia: usia,
      program: program,
      alamat: alamat ?? this.alamat,
      jadwal: jadwal ?? this.jadwal,
      metodeBayar: metodeBayar,
      items: items,
      total: total,
      status: status,
    );
  }
}