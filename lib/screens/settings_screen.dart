import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:aarvik_app/providers/settings_provider.dart';
import 'package:aarvik_app/widgets/loading_widget.dart';
import 'package:aarvik_app/widgets/error_widget.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  @override
  void initState() {
    super.initState();
    _loadSettings();
  }

  Future<void> _loadSettings() async {
    await context.read<SettingsProvider>().fetchSettings();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
      ),
      body: Consumer<SettingsProvider>(
        builder: (context, settingsProvider, child) {
          if (settingsProvider.state == SettingsLoadingState.loading) {
            return const LoadingWidget(message: 'Loading settings...');
          }

          if (settingsProvider.state == SettingsLoadingState.error) {
            return ApiErrorWidget(
              message: settingsProvider.errorMessage ?? 'Failed to load settings',
              onRetry: _loadSettings,
            );
          }

          return ListView(
            padding: const EdgeInsets.all(16.0),
            children: [
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Language',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const SizedBox(height: 8),
                      DropdownButtonFormField<String>(
                        initialValue: settingsProvider.language,
                        items: const [
                          DropdownMenuItem(value: 'English', child: Text('English')),
                          DropdownMenuItem(value: 'Hindi', child: Text('Hindi')),
                        ],
                        onChanged: (value) {
                          if (value != null) {
                            settingsProvider.setLanguage(value);
                          }
                        },
                        decoration: const InputDecoration(
                          border: OutlineInputBorder(),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Age Group',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const SizedBox(height: 8),
                      DropdownButtonFormField<int>(
                        initialValue: settingsProvider.ageGroup,
                        items: const [
                          DropdownMenuItem(value: 1, child: Text('1-3 years')),
                          DropdownMenuItem(value: 2, child: Text('3-5 years')),
                          DropdownMenuItem(value: 3, child: Text('5+ years')),
                        ],
                        onChanged: (value) {
                          if (value != null) {
                            settingsProvider.setAgeGroup(value);
                          }
                        },
                        decoration: const InputDecoration(
                          border: OutlineInputBorder(),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Usage Time Limit',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        '${settingsProvider.usageTimeLimit} minutes',
                        style: Theme.of(context).textTheme.bodyLarge,
                      ),
                      Slider(
                        value: settingsProvider.usageTimeLimit.toDouble(),
                        min: 10,
                        max: 120,
                        divisions: 11,
                        label: '${settingsProvider.usageTimeLimit} min',
                        onChanged: (value) {
                          settingsProvider.setUsageTimeLimit(value.toInt());
                        },
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 32),
              OutlinedButton(
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (context) => AlertDialog(
                      title: const Text('Reset Settings'),
                      content: const Text('Are you sure you want to reset all settings to default?'),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.pop(context),
                          child: const Text('Cancel'),
                        ),
                        TextButton(
                          onPressed: () {
                            settingsProvider.resetSettings();
                            Navigator.pop(context);
                          },
                          child: const Text('Reset'),
                        ),
                      ],
                    ),
                  );
                },
                child: const Text('Reset Settings'),
              ),
            ],
          );
        },
      ),
    );
  }
}