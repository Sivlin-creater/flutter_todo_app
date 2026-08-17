import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:todoflutter/data/models/tasks.dart';
import 'package:todoflutter/utils/utils.dart';

class FirestoreTaskDatasource {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final String _collection = 'tasks';

  Future<void> addTask(Tasks task) async {
    await _firestore.collection(_collection).add(task.toJson());
  }

  Future<void> updateTask(Tasks task) async {
    if (task.id != null) {
      await _firestore.collection(_collection).doc(task.id.toString()).update(task.toJson());
    }
  }

  Future<void> deleteTask(Tasks task) async {
    if (task.id != null) {
      await _firestore.collection(_collection).doc(task.id.toString()).delete();
    }
  }

  Future<List<Tasks>> getAllTasks() async {
    final snapshot = await _firestore.collection(_collection).get();
    return snapshot.docs.map((doc) {
      final data = Map<String, dynamic>.from(doc.data());
      data[TaskKeys.id] = doc.id; // Add the document ID as id
      return Tasks.fromJson(data);
    }).toList();
  }
}