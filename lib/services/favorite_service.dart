import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/amiibo_model.dart';

class FavoriteService {
  static const String _key = 'favorite_amiibos';

  Future<void> addFavorite(Amiibo amiibo) async {
    final prefs = await SharedPreferences.getInstance();
    final favorites = await getFavorites();
    
    if (!favorites.any((a) => a.uniqueId == amiibo.uniqueId)) {
      favorites.add(amiibo);
      final jsonList = favorites.map((a) => a.toJson()).toList();
      await prefs.setString(_key, json.encode(jsonList));
    }
  }

  Future<void> removeFavorite(String uniqueId) async {
    final prefs = await SharedPreferences.getInstance();
    final favorites = await getFavorites();
    
    favorites.removeWhere((a) => a.uniqueId == uniqueId);
    final jsonList = favorites.map((a) => a.toJson()).toList();
    await prefs.setString(_key, json.encode(jsonList));
  }

  Future<List<Amiibo>> getFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    final String? jsonString = prefs.getString(_key);
    
    if (jsonString == null) {
      return [];
    }
    
    final List<dynamic> jsonList = json.decode(jsonString);
    return jsonList.map((json) => Amiibo.fromJson(json)).toList();
  }

  Future<bool> isFavorite(String uniqueId) async {
    final favorites = await getFavorites();
    return favorites.any((a) => a.uniqueId == uniqueId);
  }
}
