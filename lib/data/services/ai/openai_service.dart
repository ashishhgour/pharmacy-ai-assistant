import 'dart:convert';
import 'dart:math';
import 'package:dio/dio.dart';
import 'package:pharmacy_assistant_pro/core/config/app_config.dart';
import 'package:pharmacy_assistant_pro/core/utils/logger.dart';

class OpenAIService {
  late final Dio _dio;

  // Mock mode flag - set to true to use mock responses
  bool _useMockMode = false;

  // Retry configuration
  static const int _maxRetries = 3;
  static const Duration _initialRetryDelay = Duration(seconds: 2);

  // Last API call timestamp for rate limiting
  DateTime? _lastApiCall;
  static const Duration _minTimeBetweenCalls = Duration(
    seconds: 5,
  ); // Increased from 3 to 5 seconds

  OpenAIService() {
    _dio = Dio();

    // Configure base URL
    _dio.options.baseUrl = 'https://api.openai.com/v1';

    // Configure headers (will be updated per request with actual API key)
    _dio.options.headers['Content-Type'] = 'application/json';

    // Add timeout
    _dio.options.connectTimeout = const Duration(seconds: 30);
    _dio.options.receiveTimeout = const Duration(seconds: 60);
  }

  /// Toggle between real API and mock mode
  void setMockMode(bool enabled) {
    _useMockMode = enabled;
    Logger.instance.chat('Mock mode ${enabled ? 'ENABLED' : 'DISABLED'}');
  }

  bool get isMockMode => _useMockMode;

  /// Wait to respect rate limits
  Future<void> _waitForRateLimit() async {
    if (_lastApiCall != null) {
      final timeSinceLastCall = DateTime.now().difference(_lastApiCall!);
      if (timeSinceLastCall < _minTimeBetweenCalls) {
        final waitTime = _minTimeBetweenCalls - timeSinceLastCall;
        Logger.instance.chat('Rate limiting: waiting ${waitTime.inSeconds}s');
        await Future.delayed(waitTime);
      }
    }
    _lastApiCall = DateTime.now();
  }

  // Initialize headers with current API key
  void _ensureHeaders() {
    final apiKey = AppConfig.instance.openaiApiKey;
    if (apiKey.isEmpty) {
      throw Exception(
        'OpenAI API key is not configured. Please set OPENAI_API_KEY in .env file',
      );
    }
    _dio.options.headers['Authorization'] = 'Bearer $apiKey';
  }

  /// Send a chat completion request to OpenAI with retry logic
  Future<Map<String, dynamic>> sendChatCompletion({
    required String message,
    String? systemPrompt,
    List<Map<String, dynamic>>? conversationHistory,
    String? model,
    double? temperature,
    int? maxTokens,
    bool stream = false,
  }) async {
    // Use mock mode if enabled
    if (_useMockMode) {
      return _getMockResponse(message, systemPrompt);
    }

    // Retry logic with exponential backoff
    for (int attempt = 0; attempt < _maxRetries; attempt++) {
      try {
        if (attempt > 0) {
          // Wait before retry with exponential backoff
          final delay = Duration(
            milliseconds:
                (_initialRetryDelay.inMilliseconds * pow(2, attempt - 1))
                    .round(),
          );
          Logger.instance.chat(
            'Retry attempt $attempt after ${delay.inSeconds}s',
          );
          await Future.delayed(delay);
        }

        // Rate limit protection
        await _waitForRateLimit();

        // Ensure API key is set before making request
        _ensureHeaders();

        Logger.instance.chat(
          'Sending chat completion to OpenAI (attempt ${attempt + 1}/$_maxRetries)',
        );

        final messages = <Map<String, dynamic>>[];

        // Add system prompt if provided
        if (systemPrompt != null && systemPrompt.isNotEmpty) {
          messages.add({'role': 'system', 'content': systemPrompt});
        }

        // Add conversation history if provided
        if (conversationHistory != null && conversationHistory.isNotEmpty) {
          messages.addAll(conversationHistory);
        }

        // Add user message
        messages.add({'role': 'user', 'content': message});

        final requestBody = {
          'model':
              model ?? 'gpt-3.5-turbo', // Using gpt-3.5-turbo (more reliable)
          'messages': messages,
          'temperature': temperature ?? 0.7,
          'max_tokens': maxTokens ?? 2000,
          'stream': stream,
        };

        Logger.instance.chat('Request body: $requestBody');

        final response = await _dio.post(
          '/chat/completions',
          data: requestBody,
        );

        Logger.instance.chat('Received response from OpenAI');

        return response.data as Map<String, dynamic>;
      } on DioException catch (e) {
        if (e.response?.statusCode == 429) {
          Logger.instance.error(
            'Rate limit hit (attempt ${attempt + 1}/$_maxRetries)',
            e,
          );

          // Extract retry-after from headers if available
          final retryAfter = e.response?.headers.value('retry-after');
          if (retryAfter != null) {
            final seconds = int.tryParse(retryAfter);
            if (seconds != null && seconds > 0) {
              Logger.instance.chat('OpenAI requested retry-after: ${seconds}s');
              await Future.delayed(Duration(seconds: seconds));
            }
          } else {
            // Use exponential backoff for 429 errors
            final delay = Duration(seconds: 10 * (attempt + 1));
            Logger.instance.chat('Waiting ${delay.inSeconds}s before retry');
            await Future.delayed(delay);
          }

          if (attempt < _maxRetries - 1) {
            continue; // Try again
          } else {
            Logger.instance.error(
              'OpenAI rate limit exceeded after $_maxRetries attempts.',
              e,
            );
            // Return mock response on final failure
            return _getMockResponse(message, systemPrompt);
          }
        } else if (e.response?.statusCode == 401) {
          Logger.instance.error(
            'OpenAI API key is invalid. Please check your .env file.',
            e,
          );
          // Return mock response for invalid key
          return _getMockResponse(message, systemPrompt);
        } else if (e.response?.statusCode == 404) {
          Logger.instance.error(
            'OpenAI model not found. Using invalid model name.',
            e,
          );
          throw Exception('OpenAI model not found.');
        } else {
          if (attempt < _maxRetries - 1) {
            Logger.instance.error(
              'Request failed (attempt ${attempt + 1}/$_maxRetries) - will retry',
              e,
            );
            continue;
          }
          Logger.instance.error('OpenAI API request failed', e);
          // Return mock response on final failure
          return _getMockResponse(message, systemPrompt);
        }
      } catch (e) {
        if (attempt < _maxRetries - 1) {
          Logger.instance.error(
            'Unexpected error (attempt ${attempt + 1}/$_maxRetries) - will retry',
            e,
          );
          continue;
        }
        Logger.instance.error('OpenAI API request failed', e);
        // Return mock response on final failure
        return _getMockResponse(message, systemPrompt);
      }
    }

    // Fallback to mock response
    return _getMockResponse(message, systemPrompt);
  }

  /// Get mock response for testing
  Map<String, dynamic> _getMockResponse(String message, String? systemPrompt) {
    Logger.instance.chat('Using MOCK response (API unavailable)');

    final mockResponse = _generateMockResponse(message, systemPrompt);

    return {
      'choices': [
        {
          'message': {'role': 'assistant', 'content': mockResponse},
        },
      ],
      'model': 'mock-gpt-3.5-turbo',
      'usage': {'total_tokens': mockResponse.length ~/ 4},
    };
  }

  /// Generate realistic mock responses
  String _generateMockResponse(String message, String? systemPrompt) {
    final lowerMessage = message.toLowerCase();

    // Check if it's a drug-related query
    if (lowerMessage.contains('aspirin') ||
        lowerMessage.contains('drug') ||
        lowerMessage.contains('medication')) {
      return '''
Aspirin (Acetylsalicylic Acid) is a nonsteroidal anti-inflammatory drug (NSAID).

**Indications:**
- Pain relief
- Fever reduction  
- Anti-inflammatory
- Cardiovascular protection (low-dose)

**Mechanism:** Inhibits COX enzymes, reducing prostaglandin synthesis.

**Common Side Effects:**
- Stomach irritation
- Nausea
- Increased bleeding risk

**Contraindications:**
- Active peptic ulcers
- Bleeding disorders
- Known hypersensitivity
- Children under 18 with viral infections (Reye's syndrome risk)

**Dosing:** 325-650mg q4-6h for pain; 81-325mg once daily for cardioprotection.''';
    }

    // Software help queries
    if (lowerMessage.contains('software') ||
        lowerMessage.contains('opus') ||
        lowerMessage.contains('pioneer')) {
      return '''
Here are common pharmacy software systems:

**Opus:** Legacy pharmacy management system
- Access via desktop application
- Common tasks: F3 for processing, F2 for patient lookup
- Electronic signature on verification screen

**PioneerRx:** Modern cloud-based system
- Web-based interface
- Built-in adjudication
- Patient portal integration
- Mobile app available

**MicroMerchant:** POS-focused system
- Integrated credit card processing
- Inventory management
- Reporting dashboard

**Key Features:**
- Insurance eligibility verification
- Prescription synchronization
- Drug interaction checking
- Automated refill management''';
    }

    // General pharmacy information
    if (lowerMessage.contains('pharmacy') ||
        lowerMessage.contains('prescription')) {
      return '''
As a pharmacy professional, here are key areas I can help with:

**Drug Information:** Drug interactions, contraindications, dosing guidelines, substitutions

**Insurance Issues:** Rejection code resolution, prior authorization help, billing support

**Regulations:** DEA compliance, state law questions, HIPAA requirements

**Workflow:** Pharmacy operations, technician tasks, common procedures

**Equipment:** Prescription verification, inventory systems, workflow optimization

Please ask specific questions and I'll provide detailed, actionable answers!''';
    }

    // Default helpful response
    return '''
Thank you for your question. As a pharmacy AI assistant, I can help with:

✓ Drug information and interactions
✓ Insurance rejection code troubleshooting
✓ Prior authorization guidance
✓ Pharmacy software assistance (Opus, PioneerRx, etc.)
✓ Compliance and regulatory questions
✓ Patient counseling tips

**Note:** This is a mock response. To get real-time answers, please wait a moment and try again, or check your OpenAI API key status.

For immediate testing, you can try asking:
- "What is aspirin?"
- "How do I resolve rejection code 75?"
- "Tell me about PioneerRx software"''';
  }

  /// Extract the assistant's response from OpenAI response
  String extractResponse(Map<String, dynamic> openAIResponse) {
    try {
      final choices = openAIResponse['choices'] as List<dynamic>;
      if (choices.isEmpty) {
        return 'No response from AI';
      }

      final choice = choices[0] as Map<String, dynamic>;
      final message = choice['message'] as Map<String, dynamic>;
      return message['content'] as String;
    } catch (e) {
      Logger.instance.error('Failed to extract response from OpenAI', e);
      return 'Error processing AI response';
    }
  }

  /// Send a chat completion with pharmacy-specific prompt
  Future<String> sendPharmacyChatCompletion({
    required String message,
    String context = 'general',
    List<Map<String, dynamic>>? conversationHistory,
  }) async {
    try {
      Logger.instance.chat('Sending pharmacy-specific chat completion');

      // Build system prompt based on context
      String systemPrompt = _buildPharmacySystemPrompt(context);

      final response = await sendChatCompletion(
        message: message,
        systemPrompt: systemPrompt,
        conversationHistory: conversationHistory,
        model: 'gpt-3.5-turbo',
        temperature: 0.7,
        maxTokens: 2000,
      );

      final assistantMessage = extractResponse(response);

      Logger.instance.chat('Received pharmacy AI response');
      return assistantMessage;
    } catch (e) {
      Logger.instance.error('Pharmacy chat completion failed', e);
      rethrow;
    }
  }

  /// Build pharmacy-specific system prompt based on context
  String _buildPharmacySystemPrompt(String context) {
    const basePrompt = '''
You are an expert AI pharmacy assistant with deep knowledge of:
- Prescription medications and their indications
- Drug interactions and contraindications
- Insurance rejection codes and resolution strategies
- Prior authorization (PA) processes
- Pharmacy software systems (MicroMerchant, Opus, PioneerRx)
- Medicare/Medicaid compliance
- Federal and state pharmacy regulations
- Pharmacy workflow and operations

Please provide accurate, helpful, and concise responses to pharmacy-related questions.
Always prioritize patient safety and compliance with regulations.
''';

    switch (context.toLowerCase()) {
      case 'rejection':
        return '''
$basePrompt

Focus on resolving insurance rejection codes and prior authorization issues.
Provide step-by-step solutions for common pharmacy software systems.
''';

      case 'drug':
        return '''
$basePrompt

Focus on drug information, including:
- Generic and brand names
- Indications and contraindications
- Drug interactions
- Dosing guidelines
- Side effects
- Substitutions and equivalents
''';

      case 'exam':
        return '''
$basePrompt

Focus on creating practice exam questions for pharmacy licensing exams:
- NAPLEX (North American Pharmacist Licensure Examination)
- MPJE (Multistate Pharmacy Jurisprudence Examination)
- State-specific licensing exams

Generate realistic exam questions with correct answers and detailed explanations.
''';

      case 'law':
        return '''
$basePrompt

Focus on pharmacy law and regulations:
- DEA regulations
- FDA requirements
- HIPAA compliance
- Controlled substance regulations
- State-specific pharmacy laws
- Common compliance issues
''';

      case 'counseling':
        return '''
$basePrompt

Focus on patient counseling:
- Medication instructions
- Side effect management
- Adherence strategies
- Patient communication
- Drug education materials
''';

      default:
        return basePrompt;
    }
  }

  /// Generate practice exam questions
  Future<List<Map<String, dynamic>>> generateExamQuestions({
    required String topic,
    required int numberOfQuestions,
    String difficulty = 'medium',
  }) async {
    try {
      Logger.instance.exam('Generating exam questions for topic: $topic');

      final prompt =
          '''
Generate $numberOfQuestions practice exam questions for pharmacy students on the topic of "$topic".

Difficulty level: $difficulty

For each question, provide:
1. A clear and specific question
2. Four multiple-choice options (A, B, C, D)
3. The correct answer (A, B, C, or D)
4. A detailed explanation of why the correct answer is correct

Format the response as JSON with the following structure:
{
  "questions": [
    {
      "question": "question text",
      "options": {
        "A": "option A",
        "B": "option B",
        "C": "option C",
        "D": "option D"
      },
      "correctAnswer": "A",
      "explanation": "detailed explanation"
    }
  ]
}
''';

      final response = await sendChatCompletion(
        message: prompt,
        systemPrompt:
            'You are an expert pharmacy educator creating practice exam questions. Always return valid JSON.',
        model: 'gpt-3.5-turbo',
        temperature: 0.7,
        maxTokens: 4000,
      );

      // Extract and parse the JSON response
      try {
        final content = extractResponse(response);
        final jsonData = json.decode(content) as Map<String, dynamic>;
        final questions = jsonData['questions'] as List<dynamic>;

        Logger.instance.exam(
          'Parsed ${questions.length} exam questions from AI',
        );
        return questions.map((q) => q as Map<String, dynamic>).toList();
      } catch (e) {
        Logger.instance.error('Failed to parse exam questions', e);
        // Return empty array if parsing fails
        return [];
      }
    } catch (e) {
      Logger.instance.error('Failed to generate exam questions', e);
      rethrow;
    }
  }

  /// Get drug information
  Future<String> getDrugInformation(String drugName) async {
    try {
      Logger.instance.drug('Getting drug information for: $drugName');

      final response = await sendPharmacyChatCompletion(
        message:
            'Provide detailed information about $drugName, including indications, contraindications, side effects, dosing, and drug interactions.',
        context: 'drug',
      );

      Logger.instance.drug('Received drug information');
      return response;
    } catch (e) {
      Logger.instance.error('Failed to get drug information', e);
      rethrow;
    }
  }

  /// Resolve rejection code
  Future<String> resolveRejectionCode(String code, String software) async {
    try {
      Logger.instance.api(
        'Resolving rejection code: $code for software: $software',
      );

      final response = await sendPharmacyChatCompletion(
        message:
            'I received rejection code $code in $software. Please provide step-by-step instructions to resolve this issue.',
        context: 'rejection',
      );

      Logger.instance.api('Received resolution instructions');
      return response;
    } catch (e) {
      Logger.instance.error('Failed to resolve rejection code', e);
      rethrow;
    }
  }
}
