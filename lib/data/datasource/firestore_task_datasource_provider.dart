import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:todoflutter/data/datasource/firestore_task_datasource.dart';

final firestoreTaskDatasourceProvider = Provider<FirestoreTaskDatasource>((ref) {
  return FirestoreTaskDatasource();
});