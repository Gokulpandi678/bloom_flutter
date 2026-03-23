import 'package:flowershop/service/depp_link_service.dart';
import 'package:flutter/material.dart';
import 'core/theme/app_theme.dart';
import 'screens/onboarding_screen.dart';
import 'routes/app_routes.dart';

final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {

  final DeepLinkService _deepLinkService = DeepLinkService();

  @override
  void initState() {
    super.initState();

    _deepLinkService.init((uri) {
      final context = navigatorKey.currentContext;

      if (context != null) {
        AppRoutes.handleDeepLink(context, uri);
      }
    });
  }

  @override
  void dispose() {
    _deepLinkService.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,

      navigatorKey: navigatorKey,

      routes: {
        '/home': (context) => const OnboardingScreen(),
      },

      home: const OnboardingScreen(),
    );
  }
}