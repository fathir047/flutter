import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/booking_model.dart';
import 'auth_service.dart';

class BookingService {
  static const String baseUrl = "http://127.0.0.1:8000/api";

  // ================= CREATE BOOKING =================
  static Future<Map<String, dynamic>> createBooking(Booking booking) async {
    try {
      print("TOKEN SAAT BOOKING: ${AuthService.token}");

      final response = await http.post(
        Uri.parse("$baseUrl/bookings"),
        headers: AuthService.headers(), // ✅ pakai helper
        body: jsonEncode(booking.toJson()),
      );

      print("STATUS: ${response.statusCode}");
      print("BODY: ${response.body}");

      final data = jsonDecode(response.body);

      return {
        "statusCode": response.statusCode,
        "data": data,
      };
    } catch (e) {
      print("ERROR BOOKING: $e");

      return {
        "statusCode": 500,
        "data": {"message": "Tidak bisa konek ke server"},
      };
    }
  }

  // ================= GET MY BOOKINGS =================
  static Future<List<Booking>> getMyBookings() async {
    try {
      print("TOKEN GET BOOKING: ${AuthService.token}");

      final response = await http.get(
        Uri.parse("$baseUrl/bookings"),
        headers: AuthService.headers(), // ✅ WAJIB
      );

      print("GET STATUS: ${response.statusCode}");
      print("GET BODY: ${response.body}");

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);

        List list = data['data'];

        return list.map((e) => Booking.fromJson(e)).toList();
      } else {
        throw Exception("Gagal mengambil data booking");
      }
    } catch (e) {
      print("ERROR GET BOOKING: $e");
      throw Exception("Error mengambil booking");
    }
  }
}