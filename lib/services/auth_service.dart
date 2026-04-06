import 'dart:convert';
import 'package:flutter_fathir/utils/storage.dart';
import 'package:http/http.dart' as http;

class AuthService {
  static const String baseUrl = "http://127.0.0.1:8000/api";

  // 🔥 GLOBAL TOKEN (dipakai semua API)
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

      print("LOGIN STATUS: ${response.statusCode}");
      print("LOGIN BODY: ${response.body}");

      final data = jsonDecode(response.body);

      if (response.statusCode == 200) {
        // ✅ SIMPAN TOKEN
        token = data['token'];
        await Storage.saveToken(token!);

        return {"status": true, "data": data};
      } else {
        return {"status": false, "message": data['message'] ?? "Login gagal"};
      }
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
          "Accept": "application/json",
          "Authorization": "Bearer $token",
        },
      );

      if (response.statusCode == 200) {
        token = null;
        await Storage.saveToken(""); // hapus token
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
    print("TOKEN LOADED: $token");
  }

  // ================= HEADER HELPER =================
  static Map<String, String> headers() {
    return {
      "Accept": "application/json",
      "Content-Type": "application/json",
      "Authorization": "Bearer $token",
    };
  }
}
