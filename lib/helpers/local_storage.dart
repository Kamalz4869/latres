import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/amiibo.dart';

class LocalStorage {
  static const String _keyFavorites = 'favorite_amiibo_v1';

  static Future<void> saveFavorites(List<Amiibo> list) async {
    final prefs = await SharedPreferences.getInstance();
    final enc = list.map((e) => jsonEncode(e.toJson())).toList();
    await prefs.setStringList(_keyFavorites, enc);
  }

  static Future<List<Amiibo>> loadFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getStringList(_keyFavorites);
    if (raw == null) return [];
    return raw.map((e) {
      final map = jsonDecode(e) as Map<String, dynamic>;
      return Amiibo.fromJson(map);
    }).toList();
  }
}
