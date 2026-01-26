import 'src/client.dart';

class FeatureFlagSDK {
  static final _client = FeatureFlagClient();

  static Future<void> init({
    required String apiKey,
    Duration refreshInterval = const Duration(seconds: 30),
  }) async {
    await _client.init(
      apiKey: apiKey,
      refreshInterval: refreshInterval,
    );
  }

  static bool isEnabled(String key, {bool fallback = false}) {
    return _client.getBool(key, fallback);
  }

  static String getString(String key, {String fallback = ""}) {
    return _client.getString(key, fallback);
  }

  static int getNumber(String key, {int fallback = 0}) {
    return _client.getNumber(key, fallback);
  }

  static void dispose() {
    _client.dispose();
  }
}
