import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/spaceflight_model.dart';

class ApiService {
  static const String baseUrl = 'https://api.spaceflightnewsapi.net/v4';
  Future<List<SpaceflightItem>> fetchItems(String endpoint) async {
    final response = await http.get(Uri.parse('$baseUrl/$endpoint/'));
    if (response.statusCode == 200) {
      final Map<String, dynamic> data = json.decode(response.body);
      final List<dynamic> results = data['results'];
      return results.map((json) => SpaceflightItem.fromJson(json)).toList();
    } else {
      throw Exception('Gagal memuat data dari server');
    }
  }

  // Fungsi untuk mengambil Detail Data berdasarkan ID
  Future<SpaceflightItem> fetchDetail(String endpoint, int id) async {
    final response = await http.get(Uri.parse('$baseUrl/$endpoint/$id/'));
    if (response.statusCode == 200) {
      final Map<String, dynamic> data = json.decode(response.body);
      return SpaceflightItem.fromJson(data);
    } else {
      throw Exception('Gagal memuat detail data');
    }
  }
}
