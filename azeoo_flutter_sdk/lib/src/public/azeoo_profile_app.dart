import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../core/router/app_router.dart';
import '../features/profile/presentation/providers/user_providers.dart';

/// Public API for embedding the AZEOO Profile SDK in a Flutter app
/// 
/// Usage:
/// ```dart
/// AzeooProfileApp(userId: "123")
/// ```
class AzeooProfileApp extends ConsumerStatefulWidget {
  /// The user ID to fetch and display profile for
  /// If not provided, will try to get from method channel (native side)
  final String? userId;

  const AzeooProfileApp({
    super.key,
    this.userId,
  });

  @override
  ConsumerState<AzeooProfileApp> createState() => _AzeooProfileAppState();
}

class _AzeooProfileAppState extends ConsumerState<AzeooProfileApp> {
  static const MethodChannel _channel = MethodChannel('com.azeoornclient/userId');
  String? _nativeUserId;

  @override
  void initState() {
    super.initState();
    _receiveUserIdFromNative();
    _setupMethodChannelHandler();
  }

  /// Listen for userId from native side
  Future<void> _receiveUserIdFromNative() async {
    try {
      final userId = await _channel.invokeMethod<String>('getUserId');
      if (userId != null && mounted) {
        setState(() {
          _nativeUserId = userId;
        });
        // Update provider
        WidgetsBinding.instance.addPostFrameCallback((_) {
          ref.read(userIdProvider.notifier).state = userId;
        });
      }
    } catch (e) {
      // Method channel might not be available if not called from native
      debugPrint('Could not get userId from native: $e');
    }
  }

  /// Setup handler for setUserId calls from native
  void _setupMethodChannelHandler() {
    _channel.setMethodCallHandler((call) async {
      if (call.method == 'setUserId') {
        final userId = call.arguments as String?;
        if (userId != null && mounted) {
          setState(() {
            _nativeUserId = userId;
          });
          WidgetsBinding.instance.addPostFrameCallback((_) {
            ref.read(userIdProvider.notifier).state = userId;
          });
        }
      }
    });
  }

  String? get _effectiveUserId => widget.userId ?? _nativeUserId ?? '1';

  @override
  Widget build(BuildContext context) {
    // Update provider with effective userId
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final currentUserId = ref.read(userIdProvider);
      if (currentUserId != _effectiveUserId) {
        ref.read(userIdProvider.notifier).state = _effectiveUserId;
      }
    });

    return ProviderScope(
      overrides: [
        // Override userIdProvider with the effective userId
        userIdProvider.overrideWith((ref) => _effectiveUserId),
      ],
      child: MaterialApp.router(
        title: 'AZEOO Profile',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
          useMaterial3: true,
          cardTheme: CardTheme(
            elevation: 2,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),
        routerConfig: ref.watch(appRouterProvider),
      ),
    );
  }
}
