import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/theme/app_dimensions.dart';
import '../../../../data/services/database/supabase_service.dart';
import '../../../../data/services/chat_service.dart';
import '../../widgets/assistant_character.dart';

class DrugInfoScreen extends StatefulWidget {
  const DrugInfoScreen({super.key});

  @override
  State<DrugInfoScreen> createState() => _DrugInfoScreenState();
}

class _DrugInfoScreenState extends State<DrugInfoScreen> {
  final TextEditingController _questionController = TextEditingController();
  String _aiResponse = '';
  bool _isLoading = false;
  String? _sessionId;

  late final ChatService _chatService;
  late final SupabaseService _supabaseService;

  @override
  void initState() {
    super.initState();
    _chatService = GetIt.instance<ChatService>();
    _supabaseService = GetIt.instance<SupabaseService>();
  }

  @override
  void dispose() {
    _questionController.dispose();
    super.dispose();
  }

  Future<void> _fetchDrugInfo() async {
    if (_questionController.text.trim().isEmpty) {
      setState(() {
        _aiResponse = "⚠️ Please enter a drug question or name.";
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
          title: 'Drug Information Query',
          module: 'drug',
        );
        _sessionId = session['id'] as String;
      }

      // Send message to AI
      await _chatService.sendMessage(
        sessionId: _sessionId!,
        message: _questionController.text.trim(),
        context: 'drug',
      );

      // Get the AI response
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Drug Information'),
        backgroundColor: AppColors.primary,
      ),
      backgroundColor: AppColors.background,
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppDimensions.padding16),
        child: Column(
          children: [
            const AssistantCharacter(
              message: "What drug would you like to learn about?",
              assistantGender: 'male',
              size: 120,
            ),
            const SizedBox(height: AppDimensions.spacing24),
            TextField(
              controller: _questionController,
              decoration: InputDecoration(
                labelText: 'Ask about a drug...',
                hintText:
                    'e.g., What is aspirin? What are the side effects of metformin?',
                filled: true,
                fillColor: AppColors.surface,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppDimensions.radius12),
                ),
                prefixIcon: const Icon(Icons.medication),
              ),
              style: AppTextStyles.bodyLarge,
              maxLines: 3,
            ),
            const SizedBox(height: AppDimensions.spacing16),
            ElevatedButton.icon(
              icon: const Icon(Icons.medical_services),
              label: const Text('Ask Assistant'),
              style: ElevatedButton.styleFrom(
                minimumSize: const Size.fromHeight(50),
                backgroundColor: Colors.green,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppDimensions.radius12),
                ),
              ),
              onPressed: _isLoading ? null : _fetchDrugInfo,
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
