import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/theme/app_dimensions.dart';
import '../../../core/router/route_definitions.dart';

class DisclaimerScreen extends StatelessWidget {
  const DisclaimerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Legal Disclaimer'),
        backgroundColor: AppColors.primary,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppDimensions.padding24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Icon(
                Icons.warning_amber_rounded,
                size: 64,
                color: Colors.orange,
              ),
              const SizedBox(height: AppDimensions.spacing16),
              const Text(
                'Important Notice',
                style: AppTextStyles.headlineSmall,
              ),
              const SizedBox(height: AppDimensions.spacing16),
              const Text(
                '''This application is intended to assist licensed pharmacists and pharmacy technicians by providing general information and guidance.

It is NOT a replacement for:
• Professional judgment
• Clinical expertise
• Legal requirements
• Regulatory compliance

Always verify any recommendations with appropriate resources and consult your supervising pharmacist or provider when needed.''',
                style: AppTextStyles.bodyLarge,
              ),
              const SizedBox(height: AppDimensions.spacing24),
              Container(
                padding: const EdgeInsets.all(AppDimensions.padding16),
                decoration: BoxDecoration(
                  color: Colors.red.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(AppDimensions.radius12),
                  border: Border.all(color: Colors.red.withOpacity(0.3)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Icon(Icons.info_outline, color: Colors.red),
                        const SizedBox(width: AppDimensions.spacing8),
                        Text(
                          'Developer Disclaimer',
                          style: AppTextStyles.titleMedium.copyWith(
                            color: Colors.red,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppDimensions.spacing12),
                    Text(
                      'The developers of this app do not assume any liability for actions taken based on the information provided. Use at your own discretion and responsibility.',
                      style: AppTextStyles.bodyMedium.copyWith(
                        color: Colors.red.shade700,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppDimensions.spacing32),
              ElevatedButton.icon(
                icon: const Icon(Icons.check),
                label: const Text('I Understand'),
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size.fromHeight(50),
                  backgroundColor: AppColors.primary,
                  foregroundColor: AppColors.white,
                ),
                onPressed: () => NavigationHelper.pop(context),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
