import 'package:todoflutter/data/data.dart';

abstract class TaskRepository {
  Future<void> addTask(Tasks task);
  Future<void> updateTask(Tasks task);
  Future<void> deleteTask(Tasks task);
  Future<List<Tasks>> getAllTasks();
}