import 'package:equatable/equatable.dart';
import 'package:todoflutter/utils/utils.dart';


class Tasks extends Equatable {
  final String? id;
  final String title;
  final String note;
  final String date;
  final String time;
  final bool isCompleted;
  final TaskCategory category;
  final bool remindMe;
  final String? reminderDate;
  final String? reminderTime;

  const Tasks({
    this.id,
    required this.title,
    required this.note,
    required this.date,
    required this.time,
    required this.isCompleted,
    required this.category,
    this.remindMe = false,
    this.reminderDate,
    this.reminderTime,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      TaskKeys.id: id,
      TaskKeys.title: title,
      TaskKeys.note: note,
      TaskKeys.date: date,
      TaskKeys.time: time,
      TaskKeys.isCompleted: isCompleted ? 1 : 0,
      TaskKeys.category: category.name,
      TaskKeys.remindMe: remindMe ? 1 : 0,
      TaskKeys.reminderDate: reminderDate,
      TaskKeys.reminderTime: reminderTime,
    };
  }

  factory Tasks.fromJson(Map<String, dynamic> map) {
    return Tasks(
      id: map[TaskKeys.id]?.toString(),
      title: (map[TaskKeys.title] as String?) ?? '',
      note: (map[TaskKeys.note] as String?) ?? '',
      date: (map[TaskKeys.date] as String?) ?? '',
      time: (map[TaskKeys.time] as String?) ?? '',
      isCompleted: map[TaskKeys.isCompleted] is bool
          ? map[TaskKeys.isCompleted]
          : ((map[TaskKeys.isCompleted] as int?) == 1),
      category: TaskCategory.stringToTaskCategory((map[TaskKeys.category] as String?) ?? 'others'),
      remindMe: map[TaskKeys.remindMe] is bool
          ? map[TaskKeys.remindMe]
          : ((map[TaskKeys.remindMe] as int?) == 1),
      reminderDate: (map[TaskKeys.reminderDate] as String?),
      reminderTime: (map[TaskKeys.reminderTime] as String?),
    );
  }

  @override
  List<Object> get props { return [id ?? '', title, note, date, time, isCompleted, remindMe, reminderDate ?? '', reminderTime ?? ''];}

  Tasks copyWith({
    String? id,
    String? title,
    String? note,
    String? time,
    String? date,
    TaskCategory? category,
    bool? isCompleted,
    bool? remindMe,
    String? reminderDate,
    String? reminderTime,
  }) {
    return Tasks(
      id: id ?? this.id,
      title: title ?? this.title,
      note: note ?? this.note,
      date: date ?? this.date,
      time: time ?? this.time,
      isCompleted: isCompleted ?? this.isCompleted,
      category: category ?? this.category,
      remindMe: remindMe ?? this.remindMe,
      reminderDate: reminderDate ?? this.reminderDate,
      reminderTime: reminderTime ?? this.reminderTime,
    );
  }
}