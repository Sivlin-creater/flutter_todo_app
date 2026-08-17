import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:todoflutter/data/data.dart';
import 'package:todoflutter/providers/provider.dart';
import 'package:todoflutter/utils/utils.dart';

@immutable
class AppAlerts {
  const AppAlerts._();

  static void displaySnackbar(BuildContext context, String message, {bool isError = false}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          message,
          style: context.textTheme.bodyMedium?.copyWith(
            color: Colors.white,
          ),
        ),
        backgroundColor: isError ? context.colorScheme.error : context.colorScheme.primary,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  static Future<void> showAlertDeleteDialog({
    required BuildContext context,
    required WidgetRef ref,
    required Tasks task,
  }) async {
    final navigator = Navigator.of(context);
    Widget cancelButton = TextButton(
      child: const Text('NO'),
      onPressed: () => navigator.pop(),
    );
    final messenger = ScaffoldMessenger.of(context);
    Widget deleteButton = TextButton(
      onPressed: () async {
        await ref.read(tasksProvider.notifier).deleteTask(task);
        messenger.showSnackBar(
          SnackBar(
            content: Text(
              'Task deleted successfully',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Colors.white),
            ),
            backgroundColor: context.colorScheme.primary,
            behavior: SnackBarBehavior.floating,
          ),
        );
        navigator.pop();
      },
      child: const Text('YES'),
    );

    AlertDialog alert = AlertDialog(
      title: const Text('Are you sure you want to delete this task?'),
      actions: [
        deleteButton,
        cancelButton,
      ],
    );

    await showDialog(
      context: context,
      builder: (BuildContext context) {
        return alert;
      },
    );
  }
}