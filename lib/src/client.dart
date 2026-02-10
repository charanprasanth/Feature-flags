import 'dart:async';
import 'api.dart';
import 'cache.dart';

class FeatureFlagClient {
  final _cache = FlagCache();
  Timer? _timer;

  late String _apiKey;

  bool _initialized = false;

  Future<void> init({required String apiKey}) async {
    if (_initialized) return;
    _initialized = true;

    _apiKey = apiKey;

    await _cache.load();
    await _fetch();
  }

  Future<void> _fetch() async {
    try {
      final flags = await Api.fetchFlags(_apiKey);
      await _cache.save(flags);
    } catch (e) {
      // fallback silently
    }
  }

  bool getBool(String key, bool fallbackValue) {
    final v = _cache.get(key);
    if (v is bool) return v;
    return fallbackValue;
  }

  void dispose() {
    _timer?.cancel();
    _timer = null;
    _initialized = false;
  }
}
