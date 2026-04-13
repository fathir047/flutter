import 'dart:convert';
import 'package:http/http.dart' as http;
import '../utils/storage.dart';

class AuthService {
  static const String baseUrl = "http://127.0.0.1:8000/api";

  static String? token;

  // ================= LOGIN =================
  static Future<Map<String, dynamic>> login(
    String email,
    String password,
  ) async {
    try {
      final response = await http.post(
        Uri.parse("$baseUrl/login"),
        headers: {
          "Accept": "application/json",
          "Content-Type": "application/json",
        },
        body: jsonEncode({"email": email, "password": password}),
      );

      print("STATUS: ${response.statusCode}");
      print("BODY: ${response.body}");

      final data = jsonDecode(response.body);

      // ✅ SUKSES
      if (response.statusCode == 200) {
        token = data['token'];
        await Storage.saveToken(token!);

        return {"status": true, "data": data};
      }

      // ❌ ADMIN / ERROR
      return {"status": false, "message": data['message'] ?? "Login gagal"};
    } catch (e) {
      return {"status": false, "message": "Tidak bisa konek ke server"};
    }
  }

  // ================= LOGOUT =================
  static Future<bool> logout() async {
    try {
      final response = await http.post(
        Uri.parse("$baseUrl/logout"),
        headers: {
          "Authorization": "Bearer $token",
          "Accept": "application/json",
        },
      );

      if (response.statusCode == 200) {
        token = null;
        await Storage.saveToken("");
        return true;
      }

      return false;
    } catch (e) {
      return false;
    }
  }

  // ================= LOAD TOKEN =================
  static Future<void> loadToken() async {
    token = await Storage.getToken();
    print("TOKEN: $token");
  }

  // ================= HEADER =================
  static Map<String, String> headers() {
    return {
      "Accept": "application/json",
      "Content-Type": "application/json",
      "Authorization": "Bearer $token",
    };
  }
}
