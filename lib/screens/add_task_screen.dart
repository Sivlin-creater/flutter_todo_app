import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:todoflutter/config/config.dart';
import 'package:todoflutter/data/data.dart';
import 'package:todoflutter/providers/provider.dart';
import 'package:todoflutter/utils/notification_service.dart';
import 'package:todoflutter/utils/utils.dart';
import 'package:todoflutter/widgets/widgets.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';

class AddTaskScreen extends ConsumerStatefulWidget {
  static AddTaskScreen builder(BuildContext context, GoRouterState state) => const AddTaskScreen();
  const AddTaskScreen({super.key});

  @override
  ConsumerState<AddTaskScreen> createState() => _AddTaskScreenState();
}

class _AddTaskScreenState extends ConsumerState<AddTaskScreen> {
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _noteController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  bool _remindMe = false;
  DateTime? _reminderDate;
  TimeOfDay? _reminderTime;

  @override
  void dispose() {
    _titleController.dispose();
    _noteController.dispose();
    super.dispose();
  }

  @override 
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: DisplayWhiteText(text: "Add Task"),
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.all(18.0),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  "Task Title",
                  style: context.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const Gap(10),
                TextFormField(
                  controller: _titleController,
                  decoration: const InputDecoration(
                    hintText: "Enter task title",
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return "Task title is required";
                    }
                    return null;
                  },
                ),
                const Gap(15),
                const CategoriesSelection(),
                const Gap(15),
                const SelectDateTime(),
                const Gap(15),
                SwitchListTile(
                  title: const Text(
                    'Remind me',
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  value: _remindMe,
                  onChanged: (val) => setState(() => _remindMe = val),
                ),
                if (_remindMe) ...[
                  const Gap(8),
                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: context.colorScheme.primary,
                            foregroundColor: context.colorScheme.onPrimary,
                          ),
                          onPressed: _selectReminderDate,
                          child: Text(
                            _reminderDate != null
                                ? DateFormat.yMMMd().format(_reminderDate!)
                                : 'Select reminder date',
                          ),
                        ),
                      ),
                      const Gap(8),
                      Expanded(
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: context.colorScheme.primary,
                            foregroundColor: context.colorScheme.onPrimary,
                          ),
                          onPressed: _selectReminderTime,
                          child: Text(
                            _reminderTime != null
                                ? Helpers.timeToString(_reminderTime!)
                                : 'Select reminder time',
                          ),
                        ),
                      ),
                    ],
                  ),
                  if (_reminderDate == null || _reminderTime == null) ...[
                    const Gap(8),
                    const Text(
                      "Please select both reminder date and time",
                      style: TextStyle(color: Colors.red, fontSize: 12),
                    ),
                  ],
                ],
                const Gap(15),
                Text(
                  "Notes", 
                  style: context.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const Gap(10),
                TextFormField(
                  controller: _noteController,
                  decoration: const InputDecoration(
                    hintText: "Enter note",
                    border: OutlineInputBorder(),
                  ),
                  maxLines: 8,
                ),
                const Gap(40),
                ElevatedButton(
                  onPressed: _createTask,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: context.colorScheme.primary,
                    foregroundColor: context.colorScheme.onPrimary,
                  ),
                  child: const Padding(
                    padding: EdgeInsets.all(8.0),
                    child: DisplayWhiteText(text: "Save Task"),
                  ),
                ),
                const Gap(15),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _selectReminderDate() async {
    final now = DateTime.now();
    final pickedDate = await showDatePicker(
      context: context,
      initialDate: _reminderDate ?? now,
      firstDate: now,
      lastDate: DateTime(now.year + 5),
    );
    if (pickedDate != null) {
      setState(() {
        _reminderDate = pickedDate;
      });
    }
  }

  void _selectReminderTime() async {
    final pickedTime = await showTimePicker(
      context: context,
      initialTime: _reminderTime ?? TimeOfDay.now(),
    );
    if (pickedTime != null) {
      setState(() {
        _reminderTime = pickedTime;
      });
    }
  }

  void _createTask() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    // Additional validation for reminder fields
    if (_remindMe && (_reminderDate == null || _reminderTime == null)) {
      setState(() {}); // Trigger rebuild to show error message
      return;
    }

    final title = _titleController.text.trim();
    final note = _noteController.text.trim();
    final time = ref.read(timeProvider);
    final date = ref.read(dateProvider);
    final category = ref.read(categoryProvider);

    final task = Tasks(
      title: title,
      note: note,
      date: DateFormat.yMMMd().format(date),
      time: Helpers.timeToString(time),
      isCompleted: false,
      category: category,
      remindMe: _remindMe,
      reminderDate: _remindMe
          ? DateFormat.yMMMd().format(_reminderDate ?? date)
          : null,
      reminderTime: _remindMe
          ? Helpers.timeToString(_reminderTime ?? time)
          : null,
    );

    await ref.read(tasksProvider.notifier).createTask(task);

    final notificationsReady = !task.remindMe ||
        await NotificationService.instance.ensurePermissionsGranted(prompt: true);

    if (!mounted) return;

    if (notificationsReady && task.remindMe && task.reminderDate != null && task.reminderTime != null) {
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
        if (scheduledDateTime.isAfter(DateTime.now())) {
          await NotificationService.instance.scheduleNotification(
            id: DateTime.now().millisecondsSinceEpoch % 100000,
            title: 'Task Reminder',
            body: '${task.title} at ${task.time}',
            scheduledDate: scheduledDateTime,
          );
        }
      } catch (e) {
        debugPrint('Notification schedule error: $e');
      }
    }

    if (!mounted) return;
    AppAlerts.displaySnackbar(
      context,
      notificationsReady
          ? "Task added successfully!"
          : "Task added, but notifications are disabled. Tap the bell on Home to enable reminders.",
    );
    context.go(RouteLocation.home);
  }
}