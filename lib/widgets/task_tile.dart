import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:todoflutter/data/data.dart';
import 'package:todoflutter/utils/extensions.dart';
import 'package:todoflutter/widgets/circle_container.dart';

class TaskTile extends StatelessWidget {
  const TaskTile({super.key, required this.task, this.onCompleted});
  final Tasks task;
  final Function(bool?)? onCompleted;

  @override
  Widget build(BuildContext context) {
    final style = context.textTheme;
    final colors = context.colorScheme;

    final textDecoration = task.isCompleted ? TextDecoration.lineThrough : TextDecoration.none;
    final fontWeight = task.isCompleted ? FontWeight.normal : FontWeight.bold;
    final double iconOpacity = task.isCompleted ? 0.3 : 0.5;
    final backgroundOpacity = task.isCompleted ? 0.1 : 0.3;
    

    return Padding(
      padding: const EdgeInsets.only(
        left: 15,
        top: 8,
        bottom: 6,
      ),
      child: Row(
        children: [
          CircleContainer(
            color: task.category.color.withValues(alpha: backgroundOpacity),
            borderColor: task.category.color,
            child: Icon(
              task.category.icon,
              color: task.category.color.withValues(alpha: iconOpacity),
            ),
          ),
          const Gap(15),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  task.title,
                  style: style.titleMedium?.copyWith(
                    decoration: textDecoration,
                    fontSize: 18,
                    fontWeight: fontWeight,
                  ),
                ),
                Row(
                  children: [
                    Text(
                      task.time,
                      style: style.titleMedium?.copyWith(
                        decoration: textDecoration,
                      ),
                    ),
                    if (task.remindMe) ...[
                      const Gap(8),
                      Icon(
                        Icons.notifications_active,
                        size: 16,
                        color: task.category.color.withValues(alpha: iconOpacity),
                      ),
                    ],
                  ],
                ),
              ],
            ),
          ),
          Checkbox(
            value: task.isCompleted, 
            onChanged: onCompleted,
            checkColor: colors.surface,
          ),
        ],
      ),
    );
  }
}