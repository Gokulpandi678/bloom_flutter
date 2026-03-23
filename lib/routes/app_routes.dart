import 'dart:developer';

import 'package:flowershop/service/storage_service.dart';
import 'package:flutter/material.dart';

class AppRoutes {
  static void handleDeepLink(BuildContext context, Uri uri) async {
    log("Deep link: $uri");

    if (uri.pathSegments.isEmpty) return;

    switch (uri.pathSegments.first) {
      case 'auth':
        if (uri.pathSegments.length > 1 && uri.pathSegments[1] == 'callback') {
          final accessToken = uri.queryParameters['accessToken'];
          final refreshToken = uri.queryParameters['refreshToken'];
          final userId = uri.queryParameters['userId'];

          log("User logged in: $userId");

          if (accessToken != null) {
            await StorageService.saveToken(accessToken);
          } else {
            log("Access token missing!");
          }

          Navigator.pushNamedAndRemoveUntil(context, '/home', (route) => false);
        }
        break;

      default:
        Navigator.pushNamed(context, '/');
    }
  }
}
