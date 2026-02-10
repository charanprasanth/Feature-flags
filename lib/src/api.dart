import 'dart:convert';
import 'package:http/http.dart' as http;

class Api {
  static const _host = "https://api.tinkers.dev";
  static const _version = "/api/v1";

  static Future<Map<String, bool>> fetchFlags(String apiKey) async {
    final res = await http.get(
      Uri.parse("$_host$_version/runtime/config"),
      headers: {"x-api-key": apiKey},
    );

    if (res.statusCode != 200) {
      throw Exception("Failed to fetch flags: ${res.statusCode}");
    }

    final decoded = jsonDecode(res.body);

    if (decoded is! Map) return {};

    final data = decoded['data'];
    if (data is! Map) return {};

    final flags = data['flags'];
    if (flags is! Map) return {};

    return flags.map<String, bool>(
      (key, value) => MapEntry(key.toString(), value == true),
    );
  }
}
