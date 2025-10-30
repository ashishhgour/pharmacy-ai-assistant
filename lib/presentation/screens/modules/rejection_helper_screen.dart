import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/theme/app_dimensions.dart';
import '../../../../data/services/database/supabase_service.dart';
import '../../../../data/services/chat_service.dart';
import '../../widgets/assistant_character.dart';

class RejectionHelperScreen extends StatefulWidget {
  const RejectionHelperScreen({super.key});

  @override
  State<RejectionHelperScreen> createState() => _RejectionHelperScreenState();
}

class _RejectionHelperScreenState extends State<RejectionHelperScreen> {
  String? _selectedSoftware;
  String? _selectedInsurance;
  final TextEditingController _rejectionCodeController =
      TextEditingController();
  String _aiResponse = '';
  bool _isLoading = false;
  String? _sessionId;

  late final ChatService _chatService;
  late final SupabaseService _supabaseService;

  final List<String> _softwareOptions = [
    'MicroMerchant',
    'Opus',
    'PioneerRx',
    'Other',
  ];

  final List<String> _insuranceOptions = [
    'Medicare',
    'Medicaid',
    'Commercial',
    'Both',
  ];

  @override
  void initState() {
    super.initState();
    _chatService = GetIt.instance<ChatService>();
    _supabaseService = GetIt.instance<SupabaseService>();
  }

  @override
  void dispose() {
    _rejectionCodeController.dispose();
    super.dispose();
  }

  Future<void> _fetchAIResponse() async {
    if (_selectedSoftware == null ||
        _selectedInsurance == null ||
        _rejectionCodeController.text.trim().isEmpty) {
      setState(() {
        _aiResponse = "⚠️ Please select all fields and enter a rejection code.";
      });
      return;
    }

    setState(() {
      _isLoading = true;
      _aiResponse = '';
    });

    try {
      // Get current user from Supabase
      final currentUser = _supabaseService.client.auth.currentUser;

      if (currentUser == null || currentUser.id.isEmpty) {
        setState(() {
          _aiResponse = "⚠️ Please login to use this feature.";
          _isLoading = false;
        });
        return;
      }

      final userId = currentUser.id;

      // Create session if not exists
      if (_sessionId == null) {
        final session = await _chatService.createSession(
          userId: userId,
          title: 'Rejection Helper',
          module: 'rejection',
        );
        _sessionId = session['id'] as String;
      }

      // Build context-aware message
      final message =
          '''
Software: $_selectedSoftware
Insurance: $_selectedInsurance
Rejection Code: ${_rejectionCodeController.text.trim()}

Explain the rejection code, how to fix it in that software, DUR override codes, PA suggestions, and Medicaid/Medicare rules.
''';

      // Send message
      await _chatService.sendMessage(
        sessionId: _sessionId!,
        message: message,
        context: 'rejection',
      );

      // Get AI response
      final messages = await _chatService.getMessages(_sessionId!);
      if (messages.isNotEmpty) {
        setState(() {
          _aiResponse = messages.last['content'] ?? '';
          _isLoading = false;
        });
      }
    } catch (e) {
      String errorMessage = "❌ Error occurred";

      if (e.toString().contains('429')) {
        errorMessage =
            "⚠️ OpenAI rate limit reached. Please:\n\n1. Wait 1-2 minutes and try again\n2. Check your OpenAI account for credits/billing\n3. Visit: https://platform.openai.com/usage";
      } else if (e.toString().contains('401')) {
        errorMessage =
            "⚠️ Invalid API key. Please check your .env file and OpenAI API key.";
      } else {
        errorMessage = "❌ Error: ${e.toString()}";
      }

      setState(() {
        _aiResponse = errorMessage;
        _isLoading = false;
      });
    }
  }

  Widget _buildDropdown({
    required String label,
    required String? value,
    required List<String> options,
    required Function(String?) onChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: AppTextStyles.titleMedium),
        const SizedBox(height: AppDimensions.spacing8),
        DropdownButtonFormField<String>(
          value: value,
          hint: const Text('Select...'),
          decoration: InputDecoration(
            filled: true,
            fillColor: AppColors.surface,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppDimensions.radius12),
            ),
          ),
          items: options.map((opt) {
            return DropdownMenuItem(value: opt, child: Text(opt));
          }).toList(),
          onChanged: onChanged,
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Rejection & PA Helper'),
        backgroundColor: AppColors.primary,
      ),
      backgroundColor: AppColors.background,
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppDimensions.padding16),
        child: Column(
          children: [
            const AssistantCharacter(
              message: "Hello! I'm here to help with rejections.",
              assistantGender: 'male',
              size: 120,
            ),
            const SizedBox(height: AppDimensions.spacing24),
            _buildDropdown(
              label: 'Pharmacy Software',
              value: _selectedSoftware,
              options: _softwareOptions,
              onChanged: (val) => setState(() => _selectedSoftware = val),
            ),
            const SizedBox(height: AppDimensions.spacing16),
            _buildDropdown(
              label: 'Insurance Type',
              value: _selectedInsurance,
              options: _insuranceOptions,
              onChanged: (val) => setState(() => _selectedInsurance = val),
            ),
            const SizedBox(height: AppDimensions.spacing16),
            TextField(
              controller: _rejectionCodeController,
              decoration: InputDecoration(
                labelText: 'Rejection Code',
                hintText: 'e.g., 75',
                filled: true,
                fillColor: AppColors.surface,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppDimensions.radius12),
                ),
                prefixIcon: const Icon(Icons.code),
              ),
            ),
            const SizedBox(height: AppDimensions.spacing20),
            ElevatedButton.icon(
              icon: const Icon(Icons.chat_bubble_outline),
              label: const Text('Ask Assistant'),
              style: ElevatedButton.styleFrom(
                minimumSize: const Size.fromHeight(50),
                backgroundColor: Colors.blue,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppDimensions.radius12),
                ),
              ),
              onPressed: _isLoading ? null : _fetchAIResponse,
            ),
            if (_isLoading)
              const Padding(
                padding: EdgeInsets.symmetric(
                  vertical: AppDimensions.spacing24,
                ),
                child: CircularProgressIndicator(),
              ),
            if (_aiResponse.isNotEmpty) _buildChatBubble(_aiResponse),
          ],
        ),
      ),
    );
  }

  Widget _buildChatBubble(String text) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppDimensions.padding16),
      margin: const EdgeInsets.only(top: AppDimensions.spacing20),
      decoration: BoxDecoration(
        color: AppColors.surface.withOpacity(0.5),
        border: Border.all(color: AppColors.primary.withOpacity(0.3)),
        borderRadius: BorderRadius.circular(AppDimensions.radius16),
      ),
      child: Text(text, style: AppTextStyles.bodyMedium),
    );
  }
}
