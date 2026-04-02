class Ruangan {
  final int id;
  final String nama;
  final String kapasitas;
  final String fasilitas;
  final String? cover; // URL gambar

  Ruangan({
    required this.id,
    required this.nama,
    required this.kapasitas,
    required this.fasilitas,
    this.cover,
  });

  factory Ruangan.fromJson(Map<String, dynamic> json) {
    return Ruangan(
      id: json['id'],
      nama: json['nama'],
      kapasitas: json['kapasitas'],
      fasilitas: json['fasilitas'],
      cover: json['cover'],
    );
  }
}
