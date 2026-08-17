import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:todoflutter/config/routes/app_routes.dart';
import 'package:todoflutter/config/routes/route_location.dart';

final navigationKey = GlobalKey<NavigatorState>();

final routeProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    navigatorKey: navigationKey,
    initialLocation: RouteLocation.home,
    routes: appRoutes,
  );
});