import 'src/client.dart';

/// Feature flag SDK for Flutter apps.
///
/// Use this SDK to initialize remote feature flags
/// and check whether a feature is enabled at runtime.
class FeatureFlagSDK {
  static final _client = FeatureFlagClient();

  /// Initializes the Feature Flag SDK using the provided [apiKey].
  ///
  /// This method must be called once during app startup
  /// before calling [isEnabled].
  static Future<void> init({required String apiKey}) async {
    await _client.init(apiKey: apiKey);
  }

  /// Returns whether the feature flag identified by [key] is enabled.
  ///
  /// If the flag is not found or not yet available
  /// the [fallback] value will be returned.
  static bool isEnabled(String key, {bool fallbackValue = false}) {
    return _client.getBool(key, fallbackValue);
  }

  /// Disposes resources used by the SDK.
  ///
  /// Call this when the SDK is no longer needed to
  /// stop background tasks and free memory.
  static void dispose() {
    _client.dispose();
  }
}
