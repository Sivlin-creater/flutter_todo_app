import 'package:go_router/go_router.dart';
import 'package:todoflutter/config/config.dart';
import 'package:todoflutter/screens/screens.dart';

final appRoutes = [
  GoRoute(
    path: RouteLocation.home,
    parentNavigatorKey: navigationKey,
    builder: HomeScreen.builder,
  ),
  GoRoute(
    path: RouteLocation.addTask,
    parentNavigatorKey: navigationKey,
    builder: AddTaskScreen.builder,
  ),
  GoRoute(
    path: RouteLocation.editTask,
    parentNavigatorKey: navigationKey,
    builder: EditTaskScreen.builder,
  ),
  GoRoute(
    path: RouteLocation.settings,
    parentNavigatorKey: navigationKey,
    builder: (context, state) => const SettingsScreen(),
  ),
];