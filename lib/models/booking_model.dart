class Booking {
  final int ruangId;
  final String tanggal;
  final String jamMulai;
  final String jamSelesai;

  Booking({
    required this.ruangId,
    required this.tanggal,
    required this.jamMulai,
    required this.jamSelesai,
  });

  Map<String, dynamic> toJson() {
    return {
      'ruang_id': ruangId,
      'tanggal': tanggal,
      'jam_mulai': jamMulai,
      'jam_selesai': jamSelesai,
    };
  }
}
