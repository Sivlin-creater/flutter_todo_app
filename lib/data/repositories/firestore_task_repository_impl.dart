import 'package:todoflutter/data/data.dart';

class FirestoreTaskRepositoryImpl implements TaskRepository {
  final FirestoreTaskDatasource _datasource;
  FirestoreTaskRepositoryImpl(this._datasource);

  @override
  Future<void> addTask(Tasks task) async {
    try {
      await _datasource.addTask(task);
    } catch (e) {
      throw '$e';
    }
  }

  @override
  Future<void> deleteTask(Tasks task) async {
    try {
      await _datasource.deleteTask(task);
    } catch (e) {
      throw '$e';
    }
  }

  @override
  Future<List<Tasks>> getAllTasks() async {
    try {
      return await _datasource.getAllTasks();
    } catch (e) {
      throw '$e';
    }
  }

  @override
  Future<void> updateTask(Tasks task) async {
    try {
      await _datasource.updateTask(task);
    } catch (e) {
      throw '$e';
    }
  }
}