import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:todoflutter/utils/extensions.dart';
import 'package:todoflutter/widgets/display_white_text.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const DisplayWhiteText(text: "Settings"),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Profile",
                style: context.textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const Gap(20),
              _buildProfileSection(context),
              const Gap(30),
              Text(
                "App Settings",
                style: context.textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const Gap(20),
              _buildAppSettingsSection(context),
              const Gap(30),
              Text(
                "About",
                style: context.textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const Gap(20),
              _buildAboutSection(context),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildProfileSection(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const CircleAvatar(
              radius: 40,
              child: Icon(Icons.person, size: 40),
            ),
            const Gap(16),
            Text(
              "Your Name",
              style: context.textTheme.titleLarge,
            ),
            const Gap(8),
            Text(
              "your.email@example.com",
              style: context.textTheme.bodyMedium?.copyWith(
                color: Colors.grey,
              ),
            ),
            const Gap(16),
            ElevatedButton(
              onPressed: () {
                // TODO: Implement profile editing
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Profile editing coming soon!")),
                );
              },
              child: const Text("Edit Profile"),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAppSettingsSection(BuildContext context) {
    return Card(
      child: Column(
        children: [
          ListTile(
            leading: const Icon(Icons.notifications),
            title: const Text("Notifications"),
            subtitle: const Text("Manage notification preferences"),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {
              // TODO: Implement notification settings
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Notification settings coming soon!")),
              );
            },
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.palette),
            title: const Text("Theme"),
            subtitle: const Text("Choose app theme"),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {
              // TODO: Implement theme settings
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Theme settings coming soon!")),
              );
            },
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.language),
            title: const Text("Language"),
            subtitle: const Text("Select app language"),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {
              // TODO: Implement language settings
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Language settings coming soon!")),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildAboutSection(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Todo Flutter App",
              style: context.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const Gap(8),
            const Text("Version 1.0.0"),
            const Gap(16),
            const Text(
              "A beautiful and functional todo app built with Flutter. "
              "Manage your tasks, set reminders, and stay organized.",
            ),
            const Gap(16),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {
                      // TODO: Implement privacy policy
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text("Privacy policy coming soon!")),
                      );
                    },
                    child: const Text("Privacy Policy"),
                  ),
                ),
                const Gap(16),
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {
                      // TODO: Implement terms of service
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text("Terms of service coming soon!")),
                      );
                    },
                    child: const Text("Terms of Service"),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}