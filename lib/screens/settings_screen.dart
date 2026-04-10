import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:aarvik_app/controllers/api_integration_controller.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  String _selectedLanguage = 'en';
  int _dailyMinutes = 60;
  int _sessionMinutes = 30;
  bool _isLoading = false;

  final List<Map<String, String>> _languages = [
    {'code': 'en', 'name': 'English'},
    {'code': 'hi', 'name': 'Hindi'},
    {'code': 'ta', 'name': 'Tamil'},
    {'code': 'te', 'name': 'Telugu'},
  ];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadUserSettings();
    });
  }

  void _loadUserSettings() {
    final controller = context.read<ApiIntegrationController>();
    final user = controller.currentUser;
    if (user != null) {
      setState(() {
        _selectedLanguage = user.preferences?.language ?? 'en';
        _dailyMinutes = user.usageLimits?.dailyMinutes ?? 60;
        _sessionMinutes = user.usageLimits?.sessionMinutes ?? 30;
      });
    }
  }

  Future<void> _saveSettings() async {
    setState(() => _isLoading = true);

    final controller = context.read<ApiIntegrationController>();
    await controller.updateUserPreferences(
      language: _selectedLanguage,
      dailyMinutes: _dailyMinutes,
      sessionMinutes: _sessionMinutes,
    );

    if (mounted) {
      setState(() => _isLoading = false);

      if (controller.userState == ApiState.error) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(controller.errorMessage ?? 'Failed to save settings'),
            backgroundColor: Colors.red,
          ),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Settings saved successfully'),
            backgroundColor: Colors.green,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
      ),
      body: Consumer<ApiIntegrationController>(
        builder: (context, controller, child) {
          if (controller.userState == ApiState.loading && !_isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          return SingleChildScrollView(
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
                  value: _selectedLanguage,
                  decoration: const InputDecoration(
                    border: OutlineInputBorder(),
                  ),
                  items: _languages.map((lang) {
                    return DropdownMenuItem<String>(
                      value: lang['code'],
                      child: Text(lang['name']!),
                    );
                  }).toList(),
                  onChanged: (value) {
                    if (value != null) {
                      setState(() => _selectedLanguage = value);
                    }
                  },
                ),
                const SizedBox(height: 24),
                Text(
                  'Usage Limits',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 16),
                Text('Daily limit: $_dailyMinutes minutes'),
                Slider(
                  value: _dailyMinutes.toDouble(),
                  min: 15,
                  max: 180,
                  divisions: 11,
                  label: '$_dailyMinutes min',
                  onChanged: (value) {
                    setState(() => _dailyMinutes = value.toInt());
                  },
                ),
                const SizedBox(height: 16),
                Text('Session limit: $_sessionMinutes minutes'),
                Slider(
                  value: _sessionMinutes.toDouble(),
                  min: 10,
                  max: 60,
                  divisions: 10,
                  label: '$_sessionMinutes min',
                  onChanged: (value) {
                    setState(() => _sessionMinutes = value.toInt());
                  },
                ),
                const SizedBox(height: 32),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: _isLoading ? null : _saveSettings,
                    child: _isLoading
                        ? const SizedBox(
                            height: 20,
                            width: 20,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : const Text('Save Settings'),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
