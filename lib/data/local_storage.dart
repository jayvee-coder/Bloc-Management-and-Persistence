import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../model/item.dart';

class LocalStorage {
  static const String key = "items";

  Future<List<Item>> loadItems() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonString = prefs.getString(key);
    if (jsonString == null) return [];

    final List decoded = json.decode(jsonString);
    return decoded.map((e) => Item.fromJson(e)).toList();
  }

  Future<void> saveItems(List<Item> items) async {
    final prefs = await SharedPreferences.getInstance();
    final jsonString =
        json.encode(items.map((e) => e.toJson()).toList());
    await prefs.setString(key, jsonString);
  }
}
