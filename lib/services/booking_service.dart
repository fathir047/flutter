import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/booking_model.dart';

class BookingService {
  static const String baseUrl = "http://127.0.0.1:8000/api";

  static Future<Map<String, dynamic>> createBooking(Booking booking) async {
    try {
      final response = await http.post(
        Uri.parse("$baseUrl/bookings"),
        headers: {
          "Content-Type": "application/json",
          "Accept": "application/json", // 🔥 WAJIB
        },
        body: jsonEncode(booking.toJson()),
      );

      print("STATUS: ${response.statusCode}");
      print("BODY: ${response.body}");

      dynamic data;

      try {
        data = jsonDecode(response.body);
      } catch (e) {
        data = {"message": "Response backend bukan JSON"};
      }

      return {"statusCode": response.statusCode, "data": data};
    } catch (e) {
      return {
        "statusCode": 500,
        "data": {"message": "Tidak bisa konek ke server"},
      };
    }
  }
}
