import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:todoflutter/data/data.dart';

final firestoreTaskRepositoryProvider = Provider<TaskRepository>((ref) {
  final datasource = ref.watch(firestoreTaskDatasourceProvider);
  return FirestoreTaskRepositoryImpl(datasource);
});