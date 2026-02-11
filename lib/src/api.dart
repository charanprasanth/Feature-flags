import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

class Api {
  static const _host = "https://api.tinkers.dev";
  static const _version = "/api/v1";

  static Future<Map<String, bool>> fetchFlags(String apiKey) async {
    final url = Uri.parse("$_host$_version/runtime/config");

    if (kDebugMode) {
      debugPrint("FeatureFlags → Fetching flags");
      debugPrint("URL → $url");
      debugPrint("API Key (first 4 chars) → ${apiKey.substring(0, 4)}****");
    }

    final res = await http.get(url, headers: {"x-api-key": apiKey});

    if (kDebugMode) {
      debugPrint("Status Code → ${res.statusCode}");
      debugPrint("Raw Response → ${res.body}");
    }

    if (res.statusCode != 200) {
      if (kDebugMode) {
        debugPrint("FeatureFlags ❌ Failed to fetch flags");
      }
      throw Exception("Failed to fetch flags: ${res.statusCode}");
    }

    final decoded = jsonDecode(res.body);

    if (kDebugMode) {
      debugPrint("Decoded JSON → $decoded");
    }

    if (decoded is! Map) {
      if (kDebugMode) debugPrint("FeatureFlags ⚠️ decoded is not a Map");
      return {};
    }

    final data = decoded['data'];
    if (data is! Map) {
      if (kDebugMode) debugPrint("FeatureFlags ⚠️ data is not a Map");
      return {};
    }

    final flags = data['flags'];
    if (flags is! Map) {
      if (kDebugMode) debugPrint("FeatureFlags ⚠️ flags is not a Map");
      return {};
    }

    final result = flags.map<String, bool>(
      (key, value) => MapEntry(key.toString(), value == true),
    );

    if (kDebugMode) {
      debugPrint("FeatureFlags ✅ Parsed Flags → $result");
    }

    return result;
  }
}
