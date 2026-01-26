import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class FlagCache {
  static const _storageKey = "feature_flags_cache";
  Map<String, dynamic> _flags = {};

  Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_storageKey);
    if (raw != null) {
      _flags = jsonDecode(raw);
    }
  }

  Future<void> save(Map<String, dynamic> flags) async {
    _flags = flags;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_storageKey, jsonEncode(flags));
  }

  dynamic get(String key) => _flags[key];
}
