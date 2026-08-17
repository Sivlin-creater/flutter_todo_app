import 'package:collection/collection.dart';
import 'package:todoflutter/data/data.dart';

class TaskState {
  final List<Tasks> tasks;

  const TaskState({
    required this.tasks,
  });

  const TaskState.initial({
    this.tasks = const [],
  });

  TaskState copyWith({
    List<Tasks>? tasks,
  }) {
    return TaskState(
      tasks: tasks ?? this.tasks,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is TaskState && const ListEquality<Tasks>().equals(tasks, other.tasks);
  }

  @override
  int get hashCode => const ListEquality<Tasks>().hash(tasks);
}