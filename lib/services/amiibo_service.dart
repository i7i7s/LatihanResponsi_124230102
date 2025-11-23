import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/amiibo_model.dart';

class AmiiboService {
  static const String baseUrl = 'https://www.amiiboapi.com/api';

  Future<List<Amiibo>> fetchAllAmiibos() async {
    try {
      final response = await http.get(Uri.parse('$baseUrl/amiibo'));
      
      if (response.statusCode == 200) {
        final Map<String, dynamic> data = json.decode(response.body);
        final List<dynamic> amiiboList = data['amiibo'] ?? [];
        return amiiboList.map((json) => Amiibo.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load amiibos');
      }
    } catch (e) {
      throw Exception('Error fetching amiibos: $e');
    }
  }

  Future<Amiibo> fetchAmiiboByHead(String head) async {
    try {
      final response = await http.get(Uri.parse('$baseUrl/amiibo/?head=$head'));
      
      if (response.statusCode == 200) {
        final Map<String, dynamic> data = json.decode(response.body);
        final List<dynamic> amiiboList = data['amiibo'] ?? [];
        if (amiiboList.isNotEmpty) {
          return Amiibo.fromJson(amiiboList[0]);
        } else {
          throw Exception('Amiibo not found');
        }
      } else {
        throw Exception('Failed to load amiibo');
      }
    } catch (e) {
      throw Exception('Error fetching amiibo: $e');
    }
  }
}
