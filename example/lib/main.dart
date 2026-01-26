import 'package:flutter/material.dart';
import 'package:feature_flags/feature_flags.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await FeatureFlags.init(
    apiKey: "YOUR_API_KEY",
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final enabled = FeatureFlags.isEnabled("new_home");

    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text("Feature Flags Demo")),
        body: Center(
          child: Text(
            enabled ? "NEW HOME ENABLED" : "OLD HOME",
            style: const TextStyle(fontSize: 24),
          ),
        ),
      ),
    );
  }
}
