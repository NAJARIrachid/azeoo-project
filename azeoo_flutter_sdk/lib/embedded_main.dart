import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'src/public/azeoo_profile_app.dart';

/// Entry point for Flutter module when embedded in native apps
/// This is called from Android native side via FlutterEngine
/// The userId will be passed via MethodChannel from native side
@pragma('vm:entry-point')
void embeddedMain() {
  runApp(
    const ProviderScope(
      // AzeooProfileApp will listen for userId from native via MethodChannel
      child: AzeooProfileApp(),
    ),
  );
}

