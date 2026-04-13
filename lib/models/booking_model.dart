class Booking {
  final int? id;
  final int ruangId;
  final String ruangan;
  final String tanggal;
  final String jamMulai;
  final String jamSelesai;
  final String status;

  Booking({
    this.id,
    required this.ruangId,
    required this.ruangan,
    required this.tanggal,
    required this.jamMulai,
    required this.jamSelesai,
    required this.status,
  });

  // ================= TO JSON =================
  Map<String, dynamic> toJson() {
    return {
      "ruang_id": ruangId,
      "tanggal": tanggal,
      "jam_mulai": jamMulai,
      "jam_selesai": jamSelesai,
    };
  }

  // ================= FROM JSON =================
  factory Booking.fromJson(Map<String, dynamic> json) {
    return Booking(
      id: json['id'],
      ruangId: json['ruang_id'],
      ruangan: json['ruangan']['nama'],
      tanggal: json['tanggal'],
      jamMulai: json['jam_mulai'],
      jamSelesai: json['jam_selesai'],
      status: json['status'],
    );
  }
}
