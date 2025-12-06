import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/user_providers.dart';
import '../widgets/profile_view.dart';

/// Profile page that displays user profile
class ProfilePage extends ConsumerWidget {
  final String userId;

  const ProfilePage({
    super.key,
    required this.userId,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Update userId provider when page is built
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(userIdProvider.notifier).state = userId;
    });

    return Scaffold(
      appBar: AppBar(
        title: const Text('Profil'),
        centerTitle: true,
        elevation: 0,
      ),
      body: ProfileView(userId: userId),
    );
  }
}



