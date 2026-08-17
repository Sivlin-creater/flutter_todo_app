import 'package:flutter/material.dart' show immutable;

@immutable
class  TaskKeys {
  const TaskKeys._();
  static const String id = 'id';
  static const String title = 'title';
  static const String note = 'note';
  static const String date = 'date';
  static const String time = 'time';
  static const String isCompleted = 'isCompleted';
  static const String category = 'category';
  static const String remindMe = 'remindMe';
  static const String reminderDate = 'reminderDate';
  static const String reminderTime = 'reminderTime';
}