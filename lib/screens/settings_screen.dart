import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../config/theme.dart';
import '../controllers/app_controller.dart';
import '../controllers/favorites_controller.dart';
import '../app/routes.dart';
import '../utils/constants.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  late TextEditingController _timeLimitController;

  @override
  void initState() {
    super.initState();
    final appController = Provider.of<AppController>(context, listen: false);
    _timeLimitController = TextEditingController(
      text: appController.preferences.usageTimeLimit.toString(),
    );
  }

  @override
  void dispose() {
    _timeLimitController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final appController = Provider.of<AppController>(context);
    final language = appController.preferences.language;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          language == 'Hindi' ? 'सेटिंग्स ⚙️' : 'Settings ⚙️',
          style: const TextStyle(fontWeight: FontWeight.w700),
        ),
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: const Icon(Icons.arrow_back_rounded),
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSectionTitle(
              context,
              language == 'Hindi' ? 'भाषा' : 'Language',
              '🌍',
            ).animate().fadeIn().slideX(begin: -0.1, end: 0),
            const SizedBox(height: 12),
            _buildLanguageSelector(context, appController)
                .animate(delay: 100.ms)
                .fadeIn()
                .slideY(begin: 0.1, end: 0),
            const SizedBox(height: 30),
            _buildSectionTitle(
              context,
              language == 'Hindi' ? 'उपयोग समय सीमा' : 'Usage Time Limit',
              '⏰',
            ).animate(delay: 200.ms).fadeIn().slideX(begin: -0.1, end: 0),
            const SizedBox(height: 12),
            _buildTimeLimitInput(context, appController, language)
                .animate(delay: 300.ms)
                .fadeIn()
                .slideY(begin: 0.1, end: 0),
            const SizedBox(height: 30),
            _buildSectionTitle(
              context,
              language == 'Hindi' ? 'डेटा प्रबंधन' : 'Data Management',
              '📊',
            ).animate(delay: 400.ms).fadeIn().slideX(begin: -0.1, end: 0),
            const SizedBox(height: 12),
            _buildResetButton(context, appController, language)
                .animate(delay: 500.ms)
                .fadeIn()
                .slideY(begin: 0.1, end: 0),
            const SizedBox(height: 40),
            _buildAppInfo(context, language)
                .animate(delay: 600.ms)
                .fadeIn(),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(BuildContext context, String title, String emoji) {
    return Row(
      children: [
        Text(
          emoji,
          style: const TextStyle(fontSize: 24),
        ),
        const SizedBox(width: 10),
        Text(
          title,
          style: Theme.of(context).textTheme.headlineMedium,
        ),
      ],
    );
  }

  Widget _buildLanguageSelector(
    BuildContext context,
    AppController appController,
  ) {
    return Row(
      children: AppConstants.languages.map((lang) {
        final isSelected = appController.preferences.language == lang;
        return Expanded(
          child: Padding(
            padding: EdgeInsets.only(
              right: lang == 'English' ? 8 : 0,
              left: lang == 'Hindi' ? 8 : 0,
            ),
            child: GestureDetector(
              onTap: () => appController.updateLanguage(lang),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                padding: const EdgeInsets.symmetric(vertical: 16),
                decoration: BoxDecoration(
                  color: isSelected ? AppTheme.primaryColor : Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: isSelected
                        ? AppTheme.primaryColor
                        : Colors.grey.shade300,
                    width: 2,
                  ),
                  boxShadow: isSelected
                      ? [
                          BoxShadow(
                            color: AppTheme.primaryColor.withOpacity(0.3),
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          ),
                        ]
                      : [],
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      lang == 'English' ? '🇬🇧' : '🇮🇳',
                      style: const TextStyle(fontSize: 24),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      lang,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: isSelected ? Colors.white : AppTheme.textPrimary,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildTimeLimitInput(
    BuildContext context,
    AppController appController,
    String language,
  ) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            language == 'Hindi'
                ? 'दैनिक उपयोग सीमा (मिनट)'
                : 'Daily usage limit (minutes)',
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _timeLimitController,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    hintText: language == 'Hindi' ? 'मिनट' : 'Minutes',
                    prefixIcon: const Icon(
                      Icons.timer_outlined,
                      color: AppTheme.primaryColor,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              ElevatedButton(
                onPressed: () {
                  final value = int.tryParse(_timeLimitController.text);
                  if (value != null && value > 0) {
                    appController.updateUsageTimeLimit(value);
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          language == 'Hindi' ? 'सहेजा गया!' : 'Saved!',
                        ),
                        backgroundColor: AppTheme.primaryColor,
                        behavior: SnackBarBehavior.floating,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                    );
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          language == 'Hindi'
                              ? 'कृपया एक मान्य संख्या दर्ज करें'
                              : 'Please enter a valid number',
                        ),
                        backgroundColor: Colors.red,
                        behavior: SnackBarBehavior.floating,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                    );
                  }
                },
                child: Text(language == 'Hindi' ? 'सहेजें' : 'Save'),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildResetButton(
    BuildContext context,
    AppController appController,
    String language,
  ) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            language == 'Hindi'
                ? 'सभी डेटा रीसेट करें'
                : 'Reset All Data',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
          ),
          const SizedBox(height: 8),
          Text(
            language == 'Hindi'
                ? 'यह पसंदीदा, हाल ही में चलाए गए और सेटिंग्स को साफ़ कर देगा'
                : 'This will clear favorites, recently played, and settings',
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () => _showResetDialog(context, appController, language),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red.shade400,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.refresh_rounded),
                  const SizedBox(width: 8),
                  Text(language == 'Hindi' ? 'रीसेट करें' : 'Reset Data'),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showResetDialog(
    BuildContext context,
    AppController appController,
    String language,
  ) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        title: Row(
          children: [
            const Icon(Icons.warning_rounded, color: Colors.orange),
            const SizedBox(width: 10),
            Text(
              language == 'Hindi' ? 'चेतावनी' : 'Warning',
              style: const TextStyle(fontWeight: FontWeight.w700),
            ),
          ],
        ),
        content: Text(
          language == 'Hindi'
              ? 'क्या आप वाकई सभी डेटा रीसेट करना चाहते हैं? यह क्रिया पूर्ववत नहीं की जा सकती।'
              : 'Are you sure you want to reset all data? This action cannot be undone.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(language == 'Hindi' ? 'रद्द करें' : 'Cancel'),
          ),
          ElevatedButton(
            onPressed: () async {
              final favController =
                  Provider.of<FavoritesController>(context, listen: false);
              await appController.resetData();
              await favController.clearFavorites();
              if (!context.mounted) return;
              Navigator.pop(context);
              Navigator.pushNamedAndRemoveUntil(
                context,
                AppRoutes.onboarding,
                (route) => false,
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
            ),
            child: Text(language == 'Hindi' ? 'रीसेट करें' : 'Reset'),
          ),
        ],
      ),
    );
  }

  Widget _buildAppInfo(BuildContext context, String language) {
    return Center(
      child: Column(
        children: [
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              color: AppTheme.primaryColor,
              borderRadius: BorderRadius.circular(18),
            ),
            child: const Center(
              child: Text(
                'A',
                style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            AppConstants.appName,
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: AppTheme.primaryColor,
                  fontWeight: FontWeight.w700,
                ),
          ),
          const SizedBox(height: 4),
          Text(
            'Version 1.0.0',
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: 8),
          Text(
            AppConstants.tagline,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: AppTheme.textSecondary.withOpacity(0.7),
                ),
          ),
        ],
      ),
    );
  }
}