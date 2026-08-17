import 'package:flutter/material.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:intl/intl.dart';
import 'package:todoflutter/data/data.dart';
import 'package:todoflutter/providers/task/task_state.dart';
import 'package:todoflutter/utils/notification_service.dart';

class TaskNotifier extends StateNotifier<TaskState> {
  final TaskRepository _repository;

  TaskNotifier(this._repository) : super(const TaskState.initial()) {
    getTasks();
  }

  Future<void> createTask(Tasks task) async {
    try {
      await _repository.addTask(task);
      
      debugPrint('[TaskNotifier] createTask added successfully)');
      getTasks();
    } catch (e, stack) {
      debugPrint('[TaskNotifier] createTask error: $e');
      debugPrintStack(stackTrace: stack);
    }
  }

  Future<void> deleteTask(Tasks task) async {
    try {
      await _repository.deleteTask(task);
      await NotificationService.instance.cancelNotification(task.id?.hashCode ?? task.hashCode);
      getTasks();
    } catch (e) {
      debugPrint(e.toString());
    }
  }

  Future<void> toggleTaskCompletion(Tasks task) async {
    try {
      final isCompleted = !task.isCompleted;
      final updatedTask = task.copyWith(isCompleted: isCompleted);
      await _repository.updateTask(updatedTask);
      
      // Cancel notification if task is now completed
      if (isCompleted) {
        await NotificationService.instance.cancelNotification(task.id?.hashCode ?? task.hashCode);
      }
      
      getTasks();
    } catch (e) {
      debugPrint(e.toString());
    }
  }

  Future<void> updateTaskData(Tasks task) async {
    try {
      await _repository.updateTask(task);
      getTasks();
    } catch (e) {
      debugPrint(e.toString());
    }
  }

  Future<void> _rescheduleNotifications(List<Tasks> tasks) async {
    // Cancel all existing notifications first
    await NotificationService.instance.cancelAllNotifications();
    
    for (final task in tasks) {
      if (task.remindMe && task.reminderDate != null && task.reminderTime != null && !task.isCompleted) {
        try {
          final reminderDate = DateFormat.yMMMd().parse(task.reminderDate!);
          final reminderTime = DateFormat.jm().parse(task.reminderTime!);
          final scheduledDateTime = DateTime(
            reminderDate.year,
            reminderDate.month,
            reminderDate.day,
            reminderTime.hour,
            reminderTime.minute,
          );

          // Only schedule notifications for future times
          if (scheduledDateTime.isAfter(DateTime.now())) {
            await NotificationService.instance.scheduleNotification(
              id: task.id?.hashCode ?? task.hashCode,
              title: 'Task Reminder',
              body: '${task.title} at ${task.time}',
              scheduledDate: scheduledDateTime,
            );
            debugPrint('[TaskNotifier] Rescheduled notification for task: ${task.title} at $scheduledDateTime');
          } else {
            debugPrint('[TaskNotifier] Skipped past notification for task: ${task.title} at $scheduledDateTime');
          }
        } catch (e) {
          debugPrint('[TaskNotifier] Error rescheduling notification for task ${task.title}: $e');
        }
      }
    }
  }

  void getTasks() async {
    try {
      final tasks = await _repository.getAllTasks();
      debugPrint('[TaskNotifier] getTasks loaded ${tasks.length} tasks');
      state = state.copyWith(tasks: tasks);
      Future(() => _rescheduleNotifications(tasks));
    } catch (e) {
      debugPrint('[TaskNotifier] getTasks error: $e');
    }
  }
}
