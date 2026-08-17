import 'package:flutter/material.dart' show immutable;

@immutable
class RouteLocation {
  const RouteLocation._();

  static String get home => '/home';
  static String get addTask => '/add-task';
  static String get editTask => '/edit-task';
  static String get settings => '/settings';
}