import 'package:flutter_riverpod/legacy.dart';
import 'package:todoflutter/utils/task_category.dart';

final categoryProvider = StateProvider.autoDispose<TaskCategory>((ref) {
  return TaskCategory.others;
});