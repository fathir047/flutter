import 'dart:convert';
import 'package:flutter_fathir/models/booking_model.dart';
import 'package:http/http.dart' as http;
import 'auth_service.dart';

class BookingHistoryService {
  static const String baseUrl = "http://127.0.0.1:8000/api";

  // ================= GET HISTORY BOOKING =================
  static Future<List<Booking>> getHistory() async {
    try {
      final response = await http.get(
        Uri.parse("$baseUrl/bookings"),
        headers: AuthService.headers(),
      );

      print("HISTORY STATUS: ${response.statusCode}");
      print("HISTORY BODY: ${response.body}");

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);

        List list = data['data'] ?? [];

        return list.map((e) => Booking.fromJson(e)).toList();
      }

      throw Exception("Gagal mengambil history booking");
    } catch (e) {
      throw Exception("Error history booking: $e");
    }
  }
}
