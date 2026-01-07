import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:navigator/screens/screen_a.dart';
import 'package:navigator/screens/screen_b.dart';
import 'package:navigator/screens/screen_c.dart';
import 'package:navigator/utils/router/paths.dart';

final RouteObserver<PageRoute> routeObserver = RouteObserver<PageRoute>();

final router = GoRouter(
  observers: [routeObserver],
  routes: [
    GoRoute(path: RoutePaths.screenA, builder: (context, state) => ScreenA()),
    GoRoute(
      path: RoutePaths.screenB,
      builder: (context, state) {
        return ScreenB();
      },
    ),
    GoRoute(
      path: RoutePaths.screenC,
      builder: (context, state) => const ScreenC(),
    ),
  ],
);
