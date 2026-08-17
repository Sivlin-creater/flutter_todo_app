import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:todoflutter/config/config.dart';
import 'package:todoflutter/providers/provider.dart';
import 'package:gap/gap.dart';
import 'package:todoflutter/utils/notification_service.dart';
import 'package:todoflutter/utils/utils.dart';
import 'package:todoflutter/widgets/widgets.dart';

class HomeScreen extends ConsumerStatefulWidget {
  static HomeScreen builder(BuildContext context, GoRouterState state) => const HomeScreen();
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  Future<void> _handleNotificationsTap() async {
    final permissionsGranted = await NotificationService.instance.ensurePermissionsGranted(prompt: true);
    if (permissionsGranted) {
      ref.read(tasksProvider.notifier).getTasks();
    }

    final pendingCount = await NotificationService.instance.pendingNotificationCount();

    if (!mounted) return;

    AppAlerts.displaySnackbar(
      context,
      permissionsGranted
          ? pendingCount == 0
              ? 'Notifications enabled. Save a task with Remind me to schedule reminders.'
              : '$pendingCount reminder notification${pendingCount == 1 ? '' : 's'} scheduled.'
          : 'Notifications are disabled, so reminders will not fire.',
    );

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final deviceSize = context.deviceSize;
    final date = ref.watch(dateProvider);
    final completedTasks = ref.watch(completedTasksProvider);
    final incompletedTasks = ref.watch(incompleteTasksProvider);

    return Scaffold(
      body: Stack(
        children: [
          AppBackground(
            headerHeight: deviceSize.height * 0.2,
            header: SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const SizedBox(height: 40), // Add space from top
                  InkWell(
                    onTap: () => Helpers.selectDate(context, ref),
                    child: DisplayWhiteText(
                      text: Helpers.dateFormatter(date),
                      fontWeight: FontWeight.normal,
                    ),
                  ),
                  const DisplayWhiteText(
                    text: "My Todo List",
                    fontSize: 40,
                    fontWeight: FontWeight.bold,
                  ),
                  ],
                ),
              ),
          ),
          Positioned(
            top: 40,
            right: 68,
            child: FutureBuilder<int>(
              future: NotificationService.instance.pendingNotificationCount(),
              builder: (context, snapshot) {
                final pendingCount = snapshot.data ?? 0;

                return Stack(
                  clipBehavior: Clip.none,
                  children: [
                    IconButton(
                      tooltip: 'Notifications',
                      icon: Icon(
                        pendingCount > 0 ? Icons.notifications_active : Icons.notifications_none,
                        color: Colors.white,
                        size: 28,
                      ),
                      onPressed: _handleNotificationsTap,
                    ),
                    if (pendingCount > 0)
                      Positioned(
                        right: 6,
                        top: 6,
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                          decoration: BoxDecoration(
                            color: Colors.amber,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Text(
                            pendingCount > 9 ? '9+' : '$pendingCount',
                            style: const TextStyle(
                              color: Colors.black,
                              fontSize: 11,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                  ],
                );
              },
            ),
          ),
          Positioned(
            top: 40,
            right: 20,
            child: IconButton(
              tooltip: 'Settings',
              icon: const Icon(Icons.settings, color: Colors.white, size: 28),
              onPressed: () => context.push(RouteLocation.settings),
            ),
          ),
          Positioned(
            top: 130,
            left: 0,
            right: 0,
            child: SafeArea(
              child: SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    DisplayTaskList(
                      tasks: incompletedTasks,
                    ),
                    
                    const Gap(14),
                    Text(
                      "Completed",
                      style: context.textTheme.headlineMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
              
                    const Gap(14),
                    DisplayTaskList(
                      tasks: completedTasks,
                      isCompletedTasks: true,
                    ),
              
                    const Gap(40),
                    ElevatedButton(
                      onPressed: () => context.push(RouteLocation.addTask),                       style: ElevatedButton.styleFrom(
                        backgroundColor: context.colorScheme.primary,
                        foregroundColor: context.colorScheme.onPrimary,
                      ),                      child: const Padding(
                        padding: EdgeInsets.all(8.0),
                        child: DisplayWhiteText(
                          text: "Add Task",
                        ),
                      ),
                      ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
