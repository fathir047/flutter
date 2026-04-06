import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_fathir/models/ruang_model.dart';
import 'package:flutter_fathir/widget/custom_navbar.dart';
import 'package:flutter_fathir/services/auth_service.dart';
import 'package:flutter_fathir/pages/ruang/ruang_detail_pages.dart';
import 'package:http/http.dart' as http;

class RuangPage extends StatefulWidget {
  const RuangPage({super.key});

  @override
  State<RuangPage> createState() => _RuangPageState();
}

class _RuangPageState extends State<RuangPage> {
  List<Ruangan> ruangans = [];
  bool isLoading = true;

  final String apiUrl = "http://127.0.0.1:8000/api/ruangans";

  @override
  void initState() {
    super.initState();
    fetchRuangans();
  }

  Future<void> fetchRuangans() async {
    try {
      final response = await http.get(
        Uri.parse(apiUrl),
        headers: {
          'Authorization': 'Bearer ${AuthService.token}',
          'Accept': 'application/json',
        },
      );

      print("STATUS: ${response.statusCode}");
      print("BODY: ${response.body}");

      if (response.statusCode == 200) {
        final data = json.decode(response.body);

        setState(() {
          ruangans = List<Ruangan>.from(
            data['data'].map((x) => Ruangan.fromJson(x)),
          );
          isLoading = false;
        });
      } else {
        setState(() {
          isLoading = false;
        });

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Gagal load data (${response.statusCode})")),
        );
      }
    } catch (e) {
      print("Error: $e");

      setState(() {
        isLoading = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Terjadi error saat mengambil data")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FB),
      appBar: const CustomNavbar(activePage: "/ruangan"),

      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : ruangans.isEmpty
          ? const Center(child: Text("Data ruangan kosong"))
          : ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: ruangans.length,
              itemBuilder: (context, index) {
                final ruangan = ruangans[index];
                String imageUrl = ruangan.cover ?? "";

                return Container(
                  margin: const EdgeInsets.only(bottom: 16),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.08),
                        blurRadius: 10,
                        offset: const Offset(0, 5),
                      ),
                    ],
                  ),
                  child: Card(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    elevation: 0,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // ================= IMAGE =================
                        if (imageUrl.isNotEmpty)
                          ClipRRect(
                            borderRadius: const BorderRadius.vertical(
                              top: Radius.circular(20),
                            ),
                            child: Stack(
                              children: [
                                Image.network(
                                  imageUrl,
                                  height: 180,
                                  width: double.infinity,
                                  fit: BoxFit.cover,
                                  errorBuilder: (context, error, stackTrace) =>
                                      Container(
                                        height: 180,
                                        color: Colors.grey[300],
                                        child: const Center(
                                          child: Icon(Icons.broken_image),
                                        ),
                                      ),
                                ),

                                Container(
                                  height: 180,
                                  decoration: BoxDecoration(
                                    gradient: LinearGradient(
                                      colors: [
                                        Colors.black.withOpacity(0.3),
                                        Colors.transparent,
                                      ],
                                      begin: Alignment.bottomCenter,
                                      end: Alignment.topCenter,
                                    ),
                                  ),
                                ),

                                Positioned(
                                  bottom: 10,
                                  left: 10,
                                  child: Text(
                                    ruangan.nama,
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),

                        // ================= CONTENT =================
                        Padding(
                          padding: const EdgeInsets.all(14),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  const Icon(Icons.people, size: 18),
                                  const SizedBox(width: 6),
                                  Text("Kapasitas: ${ruangan.kapasitas}"),
                                ],
                              ),

                              const SizedBox(height: 6),

                              Row(
                                children: [
                                  const Icon(Icons.meeting_room, size: 18),
                                  const SizedBox(width: 6),
                                  Expanded(
                                    child: Text(
                                      "Fasilitas: ${ruangan.fasilitas}",
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                ],
                              ),

                              const SizedBox(height: 12),

                              SizedBox(
                                width: double.infinity,
                                child: ElevatedButton.icon(
                                  onPressed: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (_) =>
                                            RuangDetailPage(ruangan: ruangan),
                                      ),
                                    );
                                  },
                                  icon: const Icon(Icons.visibility),
                                  label: const Text("Lihat Detail"),
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: const Color(0xFF3F51B5),
                                    foregroundColor: Colors.white,
                                    padding: const EdgeInsets.symmetric(
                                      vertical: 14,
                                    ),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}
