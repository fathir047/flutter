class Booking {
  final int id;
  final String ruangan;
  final String tanggal;///
  final String jamMulai;
  final String jamSelesai;
  final String status;

  Booking({
    required this.id,
    required this.ruangan,
    required this.tanggal,
    required this.jamMulai,
    required this.jamSelesai,
    required this.status, required ruangId,
  });

  factory Booking.fromJson(Map<String, dynamic> json) {
    return Booking(
      id: json['id'],
      ruangan: json['ruangan']['nama'],
      tanggal: json['tanggal'],
      jamMulai: json['jam_mulai'],
      jamSelesai: json['jam_selesai'],
      status: json['status'], ruangId: null,
    );
  }

  Object? toJson() {}
}
