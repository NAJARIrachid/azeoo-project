import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../features/profile/presentation/pages/profile_page.dart';
import '../../features/profile/presentation/providers/user_providers.dart';

/// Application router configuration using go_router
final appRouterProvider = Provider<GoRouter>((ref) {
  // Watch userId to rebuild router when it changes
  ref.watch(userIdProvider);
  
  final userId = ref.read(userIdProvider);
  final effectiveUserId = userId ?? '1';
  
  return GoRouter(
    initialLocation: '/profile/$effectiveUserId',
    routes: [
      GoRoute(
        path: '/',
        redirect: (context, state) {
          final currentUserId = ref.read(userIdProvider);
          final currentEffectiveUserId = currentUserId ?? '1';
          return '/profile/$currentEffectiveUserId';
        },
      ),
      GoRoute(
        path: '/profile/:userId',
        name: 'profile',
        builder: (context, state) {
          final userId = state.pathParameters['userId'] ?? '';
          return ProfilePage(userId: userId);
        },
      ),
    ],
  );
});

/// Default router instance (used when provider is not available)
final appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      redirect: (context, state) {
        return '/profile/1'; // Default to userId 1
      },
    ),
    GoRoute(
      path: '/profile/:userId',
      name: 'profile',
      builder: (context, state) {
        final userId = state.pathParameters['userId'] ?? '';
        return ProfilePage(userId: userId);
      },
    ),
  ],
);

