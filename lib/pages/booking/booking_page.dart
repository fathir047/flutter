import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_fathir/models/booking_model.dart';
import 'package:flutter_fathir/services/booking_service.dart';
import 'package:http/http.dart' as http;

class BookingPage extends StatefulWidget {
  final int ruangId;

  const BookingPage({super.key, required this.ruangId});

  @override
  State<BookingPage> createState() => _BookingPageState();
}

class _BookingPageState extends State<BookingPage> {
  List ruangans = [];
  Map? selectedRuang;

  DateTime? selectedDate;
  TimeOfDay? jamMulai;
  TimeOfDay? jamSelesai;

  bool isLoading = false;

  final String apiUrl = "http://127.0.0.1:8000/api/ruangans";

  @override
  void initState() {
    super.initState();
    fetchRuangan();
  }

  Future<void> fetchRuangan() async {
    try {
      final res = await http.get(Uri.parse(apiUrl));

      final data = jsonDecode(res.body);

      setState(() {
        ruangans = data['data'];
        selectedRuang = ruangans.firstWhere((r) => r['id'] == widget.ruangId);
      });
    } catch (e) {
      print("ERROR FETCH: $e");
    }
  }

  // ================= PICKER =================
  Future<void> pickDate() async {
    final picked = await showDatePicker(
      context: context,
      firstDate: DateTime.now(),
      lastDate: DateTime(2030),
      initialDate: DateTime.now(),
    );
    if (picked != null) setState(() => selectedDate = picked);
  }

  Future<void> pickTime(bool mulai) async {
    final picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );

    if (picked != null) {
      setState(() {
        mulai ? jamMulai = picked : jamSelesai = picked;
      });
    }
  }

  String formatDate(DateTime d) =>
      "${d.year}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}";

  String formatTime(TimeOfDay t) =>
      "${t.hour.toString().padLeft(2, '0')}:${t.minute.toString().padLeft(2, '0')}:00";

  // ================= VALIDASI =================
  String? validateInput() {
    if (selectedDate == null) return "Tanggal wajib diisi!";
    if (jamMulai == null) return "Jam mulai wajib diisi!";
    if (jamSelesai == null) return "Jam selesai wajib diisi!";

    final now = DateTime.now();

    final mulai = DateTime(
      selectedDate!.year,
      selectedDate!.month,
      selectedDate!.day,
      jamMulai!.hour,
      jamMulai!.minute,
    );

    final selesai = DateTime(
      selectedDate!.year,
      selectedDate!.month,
      selectedDate!.day,
      jamSelesai!.hour,
      jamSelesai!.minute,
    );

    if (selectedDate!.isBefore(DateTime(now.year, now.month, now.day))) {
      return "Tanggal sudah lewat!";
    }

    if (mulai.isBefore(now)) {
      return "Jam mulai sudah lewat!";
    }

    if (!selesai.isAfter(mulai)) {
      return "Jam selesai harus lebih besar!";
    }

    return null;
  }

  // ================= SUBMIT FIX =================
  Future<void> submitBooking() async {
    final error = validateInput();

    if (error != null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(error)));
      return;
    }

    try {
      setState(() => isLoading = true);

      final booking = Booking(
        
        ruangId: selectedRuang!['id'],
        tanggal: formatDate(selectedDate!),
        jamMulai: formatTime(jamMulai!),
        jamSelesai: formatTime(jamSelesai!),
      );

      final result = await BookingService.createBooking(booking);

      if (result["statusCode"] == 201) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text("Booking berhasil!")));
        Navigator.pop(context);
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(result["data"]["message"].toString())),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("Terjadi error")));
    } finally {
      setState(() => isLoading = false); // 🔥 FIX loading
    }
  }

  // ================= UI =================
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Booking Ruangan"),
        backgroundColor: const Color(0xFF3F51B5),
      ),
      body: ruangans.isEmpty
          ? const Center(child: CircularProgressIndicator())
          : Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  // IMAGE
                  if (selectedRuang != null && selectedRuang!['cover'] != null)
                    ClipRRect(
                      borderRadius: BorderRadius.circular(15),
                      child: Image.network(
                        selectedRuang!['cover'],
                        height: 140,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    ),

                  const SizedBox(height: 15),

                  // DROPDOWN
                  DropdownButtonFormField<int>(
                    value: selectedRuang?['id'],
                    decoration: const InputDecoration(
                      labelText: "Pilih Ruangan",
                      border: OutlineInputBorder(),
                    ),
                    items: ruangans.map<DropdownMenuItem<int>>((r) {
                      return DropdownMenuItem(
                        value: r['id'],
                        child: Text(r['nama']),
                      );
                    }).toList(),
                    onChanged: (val) {
                      setState(() {
                        selectedRuang = ruangans.firstWhere(
                          (r) => r['id'] == val,
                        );
                      });
                    },
                  ),

                  const SizedBox(height: 15),

                  // DATE
                  ListTile(
                    tileColor: Colors.grey[100],
                    title: Text(
                      selectedDate == null
                          ? "Pilih Tanggal"
                          : formatDate(selectedDate!),
                    ),
                    trailing: const Icon(Icons.calendar_today),
                    onTap: pickDate,
                  ),

                  const SizedBox(height: 10),

                  // TIME
                  ListTile(
                    tileColor: Colors.grey[100],
                    title: Text(
                      jamMulai == null
                          ? "Jam Mulai"
                          : jamMulai!.format(context),
                    ),
                    trailing: const Icon(Icons.access_time),
                    onTap: () => pickTime(true),
                  ),

                  const SizedBox(height: 10),

                  ListTile(
                    tileColor: Colors.grey[100],
                    title: Text(
                      jamSelesai == null
                          ? "Jam Selesai"
                          : jamSelesai!.format(context),
                    ),
                    trailing: const Icon(Icons.access_time),
                    onTap: () => pickTime(false),
                  ),

                  const Spacer(),

                  // BUTTON
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: isLoading ? null : submitBooking,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF0D6EFD),
                        padding: const EdgeInsets.symmetric(vertical: 14),
                      ),
                      child: isLoading
                          ? const CircularProgressIndicator(color: Colors.white)
                          : const Text("Booking Sekarang"),
                    ),
                  ),
                ],
              ),
            ),
    );
  }
}
