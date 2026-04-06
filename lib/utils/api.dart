import 'package:flutter_fathir/services/auth_service.dart';

class Api {
  static const String baseUrl = 'http://127.0.0.1:8000/api';

  static Map<String, String> headers() {
    return {
      "Content-Type": "application/json",
      "Authorization": "Bearer ${AuthService.token}",
    };
  }
}
