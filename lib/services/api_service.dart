import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/amiibo.dart';

class ApiService {
  static const String _base = 'https://www.amiiboapi.com/api/amiibo';

  /// Get all amiibo
  static Future<List<Amiibo>> getAllAmiibo() async {
    final uri = Uri.parse(_base);
    final resp = await http.get(uri);
    if (resp.statusCode == 200) {
      final data = jsonDecode(resp.body) as Map<String, dynamic>;
      final list = data['amiibo'] as List<dynamic>;
      return list
          .map((e) => Amiibo.fromJson(e as Map<String, dynamic>))
          .toList();
    } else {
      throw Exception('Failed to load amiibo (status ${resp.statusCode})');
    }
  }

  /// Get amiibo by head (returns list but we take first)
  static Future<Amiibo?> getAmiiboByHead(String head) async {
    final uri = Uri.parse('$_base/?head=$head');
    final resp = await http.get(uri);
    if (resp.statusCode == 200) {
      final data = jsonDecode(resp.body) as Map<String, dynamic>;
      final list = data['amiibo'] as List<dynamic>;
      if (list.isNotEmpty) {
        return Amiibo.fromJson(list[0] as Map<String, dynamic>);
      }
    }
    return null;
  }
}
