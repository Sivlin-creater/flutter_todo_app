import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:todoflutter/data/data.dart';
import 'package:todoflutter/providers/provider.dart';
import 'package:todoflutter/utils/helpers.dart';

final tasksProvider = StateNotifierProvider<TaskNotifier, TaskState>((ref) {
  final repository = ref.watch(taskRepositoryProvider);
  return TaskNotifier(repository);
});

final incompleteTasksProvider = Provider<List<Tasks>>((ref) {
  final tasks = ref.watch(tasksProvider).tasks;
  final date = ref.watch(dateProvider);
  return tasks.where((task) => !task.isCompleted && Helpers.isTaskFromSelectedDate(task, date)).toList();
});

final completedTasksProvider = Provider<List<Tasks>>((ref) {
  final tasks = ref.watch(tasksProvider).tasks;
  final date = ref.watch(dateProvider);
  return tasks.where((task) => task.isCompleted && Helpers.isTaskFromSelectedDate(task, date)).toList();
});