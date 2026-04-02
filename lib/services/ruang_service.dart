import 'dart:convert';
import 'dart:io';
import 'package:flutter_fathir/models/ruang_model.dart';

class RuanganService {
  final String baseUrl =
      'http://10.0.2.2:8000/api/ruangans'; // ganti sesuai IP / host Laravel

  Future<List<Ruangan>> getRuangans() async {
    final client = HttpClient();
    try {
      final request = await client.getUrl(Uri.parse('$baseUrl/ruangans'));
      final response = await request.close();
      final body = await response.transform(utf8.decoder).join();
      final data = jsonDecode(body);

      if (response.statusCode == 200 && data['status'] == true) {
        List<Ruangan> list = (data['data'] as List)
            .map((json) => Ruangan.fromJson(json))
            .toList();
        return list;
      } else {
        throw Exception(data['message'] ?? 'Gagal mengambil data');
      }
    } catch (e) {
      throw Exception('Tidak bisa terhubung ke server');
    } finally {
      client.close();
    }
  }
}
