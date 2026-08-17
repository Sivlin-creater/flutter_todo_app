// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import 'package:todoflutter/data/data.dart';
import 'package:todoflutter/utils/extensions.dart';
import 'package:todoflutter/widgets/circle_container.dart';

class TaskDetails extends StatelessWidget {
  const TaskDetails({super.key, required this.tasks, this.onEdit});
  final Tasks tasks;
  final VoidCallback? onEdit;

  @override
  Widget build(BuildContext context) {
    final style = context.textTheme;

    return Padding(
      padding: const EdgeInsets.all(40),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          if (onEdit != null) ...[
            Align(
              alignment: Alignment.topRight,
              child: IconButton(
                icon: const Icon(Icons.edit),
                onPressed: onEdit,
              ),
            ),
            const Gap(10),
          ],
          CircleContainer(
            color: tasks.category.color.withValues(alpha: 0.3),
            borderColor: tasks.category.color,
            child: Icon(
              tasks.category.icon,
              color: tasks.category.color,
            ),
          ),
          const Gap(15),
          Text(
            tasks.title,
            style: style.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
              fontSize: 20,
            ),
          ),
          Text(
            tasks.time,
            style: style.titleMedium,
          ),
          const Gap(15),
          Visibility(
            visible: !tasks.isCompleted,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text("Task to be completed on "),
                Text(tasks.date),
                Icon(
                  Icons.check_box,
                  color: tasks.category.color,
                ),
              ],
            ),
          ),
          const Gap(15),
          Divider(
            thickness: 1.5,
            color: tasks.category.color,
          ),
          const Gap(15),
          Text(
            tasks.note.isEmpty
              ? "There is no additional note for this task."
              : tasks.note,
            style: context.textTheme.titleMedium,
            textAlign: TextAlign.center,
          ),
          const Gap(16),
          Visibility(
            visible: tasks.remindMe && tasks.reminderDate != null && tasks.reminderTime != null,
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.notifications_active,
                      color: tasks.category.color,
                    ),
                    const Gap(8),
                    Text(
                      "Reminder: ${tasks.reminderDate} at ${tasks.reminderTime}",
                      style: context.textTheme.titleMedium,
                    ),
                  ],
                ),
                const Gap(16),
              ],
            ),
          ),
          Visibility(
            visible: tasks.isCompleted,
            child: const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("Task Completed"),
                Icon(
                  Icons.check_box,
                  color: Colors.green,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
