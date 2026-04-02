import 'package:flutter/material.dart';
import 'package:flutter_fathir/pages/booking/booking_page.dart';

class RuangDetailPage extends StatelessWidget {
  final Map<String, dynamic> ruangan;

  const RuangDetailPage({super.key, required this.ruangan});

  @override
  Widget build(BuildContext context) {
    String imageUrl = ruangan['cover'] ?? "";

    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FB),

      appBar: AppBar(
        title: const Text("Detail Ruangan"),
        backgroundColor: const Color(0xFF3F51B5),
        elevation: 0,
      ),

      body: Column(
        children: [
          // ================= IMAGE =================
          Padding(
            padding: const EdgeInsets.all(16),
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 10,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Image.network(
                  imageUrl,
                  width: double.infinity,
                  height: 180,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      height: 180,
                      color: Colors.grey[300],
                      child: const Center(
                        child: Icon(Icons.broken_image, size: 50),
                      ),
                    );
                  },
                ),
              ),
            ),
          ),

          // ================= CONTENT =================
          Expanded(
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Nama
                  Text(
                    ruangan['nama'] ?? "-",
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 20),

                  // ================= INFO CARD =================
                  Container(
                    padding: const EdgeInsets.all(15),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF1F4FF),
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Column(
                      children: [
                        infoItem(
                          Icons.people,
                          "Kapasitas",
                          ruangan['kapasitas'] ?? "-",
                        ),
                        const Divider(),
                        infoItem(
                          Icons.meeting_room,
                          "Fasilitas",
                          ruangan['fasilitas'] ?? "-",
                        ),
                      ],
                    ),
                  ),

                  const Spacer(),

                  // ================= BUTTON =================
                  Row(
                    children: [
                      // tombol kembali
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: () {
                            Navigator.pop(context);
                          },
                          icon: const Icon(Icons.arrow_back),
                          label: const Text("Kembali"),
                          style: OutlinedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(width: 10),

                      // tombol booking (🔥 lebih mencolok)
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => BookingPage(
                                  ruangId: ruangan['id'], // 🔥 kirim id ruangan
                                ),
                              ),
                            );
                          },
                          icon: const Icon(Icons.event_available),
                          label: const Text("Booking"),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(
                              0xFF0D6EFD,
                            ), // 🔥 beda warna biar menonjol
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            elevation: 3,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                        ),
                      ),
                    ],
                  )
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ================= COMPONENT =================
  Widget infoItem(IconData icon, String title, String value) {
    return Row(
      children: [
        Icon(icon, color: const Color(0xFF3F51B5)),
        const SizedBox(width: 10),
        Text("$title:", style: const TextStyle(fontWeight: FontWeight.bold)),
        const SizedBox(width: 5),
        Expanded(child: Text(value)),
      ],
    );
  }
}
