import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:todoflutter/config/config.dart';
import 'package:todoflutter/data/data.dart';
import 'package:todoflutter/providers/provider.dart';
import 'package:todoflutter/utils/utils.dart';
import 'package:todoflutter/widgets/widgets.dart';

class DisplayTaskList extends ConsumerWidget {
  const DisplayTaskList({super.key, required this.tasks, this.isCompletedTasks=false});

  final List<Tasks> tasks;
  final bool isCompletedTasks;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final deviceSize = context.deviceSize;
    final height = isCompletedTasks ? deviceSize.height * 0.25 : deviceSize.height * 0.3;
    final emptyTasksAlert = isCompletedTasks
        ? "No completed tasks yet!"
        : "No tasks to do!";

    return CommonContainer(
      height: height,
      child: tasks.isEmpty
          ? Center(
            child: Text(
              emptyTasksAlert,
              style: context.textTheme.headlineSmall,
            ),
          )
          : ListView.separated(
              shrinkWrap: true,
              itemCount: tasks.length,
              padding: EdgeInsets.zero,
              itemBuilder: (ctx, index) {
                final task = tasks[index];

                return InkWell(
                  onLongPress: () async {
                    //TODO-Delete tasks
                    await AppAlerts.showAlertDeleteDialog(
                      context: context, 
                      ref: ref, 
                      task: task,
                    );
                  },

                  onTap: () async {
                    //TODO-show task details
                    await showModalBottomSheet(
                      context: context, 
                      builder: (ctx) {
                        return TaskDetails(
                          tasks: task,
                          onEdit: () {
                            Navigator.of(ctx).pop(); // Close the bottom sheet
                            context.push(RouteLocation.editTask, extra: task);
                          },
                        );
                      }
                    );
                  },
                
                child: TaskTile(
                  task: task,
                  onCompleted: (value) async {
                    final messenger = ScaffoldMessenger.of(context);
                    await ref.read(tasksProvider.notifier).toggleTaskCompletion(task);
                    messenger.showSnackBar(
                      SnackBar(
                        backgroundColor: context.colorScheme.primary,
                        content: Text(
                          task.isCompleted ? "Task incompleted!" : "Task completed!",
                          style: context.textTheme.bodyMedium,
                        ),
                      ),
                    );
                  },
                ),
                );
              }, 
              separatorBuilder: (context, index) => const Divider(thickness: 1.5,),
          ),
    );
  }
}