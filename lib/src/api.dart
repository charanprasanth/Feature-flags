import 'dart:convert';
import 'package:http/http.dart' as http;

class Api {
  static const _base =
      "https://feature-flags-be-production.up.railway.app";

  static Future<Map<String, bool>> fetchFlags(
  String apiKey,
) async {
  final res = await http.get(
    Uri.parse("$_base/sdk/flags"),
    headers: {
      "x-api-key": apiKey,
    },
  );

  if (res.statusCode != 200) {
    throw Exception("Failed to fetch flags");
  }

  final List data = jsonDecode(res.body);

  return {
    for (final f in data) f['key'] as String: f['value'] as bool
  };
}

}
