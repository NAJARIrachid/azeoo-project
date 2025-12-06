import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'src/public/azeoo_profile_app.dart';

/// Entry point for the Flutter module when run standalone
/// For embedded usage, see embedded_main.dart
void main() {
  runApp(
    const ProviderScope(
      child: AzeooProfileApp(userId: '1'),
    ),
  );
}

