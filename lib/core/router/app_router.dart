import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'app_router.g.dart';

/// Application route paths.
abstract final class AppRoutes {
  static const String notices = '/';
}

@Riverpod(keepAlive: true)
GoRouter appRouter(Ref ref) {
  return GoRouter(
    initialLocation: AppRoutes.notices,
    routes: <RouteBase>[
      GoRoute(
        path: AppRoutes.notices,
        name: 'notices',
        builder: (context, state) =>
            const Scaffold(body: Center(child: Text('Notice 101'))),
      ),
    ],
  );
}
