import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/theme/app_dimensions.dart';
import '../../../core/router/route_definitions.dart';
import '../widgets/assistant_character.dart';

class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> {
  String _selectedGender = 'male';

  Future<void> _saveAndContinue() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('assistantGender', _selectedGender);

    if (mounted) {
      NavigationHelper.goToHome(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Welcome'),
        backgroundColor: AppColors.primary,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppDimensions.padding24),
          child: Column(
            children: [
              const SizedBox(height: AppDimensions.spacing24),
              const AssistantCharacter(
                message:
                    'Hello! I am your new pharmacy assistant. I am here for whatever pharmacy question you have—from rejection help to just wanting to know a generic for a brand, I\'m here to help!',
                assistantGender: 'male',
                size: 200,
              ),
              const SizedBox(height: AppDimensions.spacing32),
              Text(
                'Choose Your Assistant',
                style: AppTextStyles.headlineMedium,
              ),
              const SizedBox(height: AppDimensions.spacing24),
              DropdownButtonFormField<String>(
                value: _selectedGender,
                decoration: InputDecoration(
                  labelText: 'Select Assistant Gender',
                  filled: true,
                  fillColor: AppColors.surface,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(AppDimensions.radius12),
                  ),
                ),
                items: const [
                  DropdownMenuItem(
                    value: 'male',
                    child: Row(
                      children: [
                        Icon(Icons.male, color: AppColors.primary),
                        SizedBox(width: AppDimensions.spacing8),
                        Text('Male Assistant'),
                      ],
                    ),
                  ),
                  DropdownMenuItem(
                    value: 'female',
                    child: Row(
                      children: [
                        Icon(Icons.female, color: AppColors.secondary),
                        SizedBox(width: AppDimensions.spacing8),
                        Text('Female Assistant'),
                      ],
                    ),
                  ),
                ],
                onChanged: (val) {
                  setState(() {
                    _selectedGender = val ?? 'male';
                  });
                },
              ),
              const SizedBox(height: AppDimensions.spacing16),
              TextButton(
                onPressed: () {
                  NavigationHelper.goToDisclaimer(context);
                },
                child: const Text(
                  'View Disclaimer',
                  style: TextStyle(decoration: TextDecoration.underline),
                ),
              ),
              const Spacer(),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  icon: const Icon(Icons.arrow_forward),
                  label: const Text('Let\'s get started'),
                  style: ElevatedButton.styleFrom(
                    minimumSize: const Size.fromHeight(50),
                    backgroundColor: AppColors.primary,
                    foregroundColor: AppColors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(
                        AppDimensions.radius12,
                      ),
                    ),
                  ),
                  onPressed: _saveAndContinue,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
