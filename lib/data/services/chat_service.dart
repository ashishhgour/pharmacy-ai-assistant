import '../services/database/supabase_service.dart';
import '../services/ai/openai_service.dart';
import '../../../core/utils/logger.dart';

class ChatService {
  final SupabaseService _supabase;
  final OpenAIService _openai;

  ChatService(this._supabase, this._openai);

  /// Send a message and get AI response
  Future<Map<String, dynamic>> sendMessage({
    required String sessionId,
    required String message,
    String context = 'general',
  }) async {
    try {
      Logger.instance.chat('Sending message to chat service');

      // Send to OpenAI (without conversation history for now to avoid 429 errors)
      final aiResponse = await _openai.sendPharmacyChatCompletion(
        message: message,
        context: context,
        conversationHistory: null,
      );

      // Save user message to database
      final userMessage = await _saveMessage(
        sessionId: sessionId,
        role: 'user',
        content: message,
      );

      // Save AI response to database
      final assistantMessage = await _saveMessage(
        sessionId: sessionId,
        role: 'assistant',
        content: aiResponse,
      );

      Logger.instance.chat('Message saved successfully');

      return {
        'userMessage': userMessage,
        'assistantMessage': assistantMessage,
        'response': aiResponse,
      };
    } catch (e) {
      Logger.instance.error('Failed to send message', e);
      rethrow;
    }
  }

  /// Save message to database
  Future<Map<String, dynamic>> _saveMessage({
    required String sessionId,
    required String role,
    required String content,
  }) async {
    try {
      Logger.instance.database('Saving message to database');

      final messageData = {
        'session_id': sessionId,
        'role': role,
        'content': content,
        'created_at': DateTime.now().toIso8601String(),
      };

      final response = await _supabase.insert(
        table: 'chat_messages',
        data: messageData,
      );

      Logger.instance.database('Message saved successfully');
      return response;
    } catch (e) {
      Logger.instance.error('Failed to save message', e);
      rethrow;
    }
  }

  /// Get conversation history (reserved for future use)
  @pragma('vm:entry-point')
  Future<List<Map<String, dynamic>>> _getConversationHistory(
    String sessionId,
  ) async {
    try {
      Logger.instance.database('Getting conversation history');

      final messages = await _supabase.query(
        table: 'chat_messages',
        filters: {'session_id': sessionId},
        orderBy: 'created_at',
      );

      final history = <Map<String, dynamic>>[];
      for (final msg in messages) {
        history.add({'role': msg['role'], 'content': msg['content']});
      }

      Logger.instance.database('Retrieved ${history.length} messages');
      return history;
    } catch (e) {
      Logger.instance.error('Failed to get conversation history', e);
      return [];
    }
  }

  /// Create a new chat session
  Future<Map<String, dynamic>> createSession({
    required String userId,
    required String title,
    String module = 'general',
  }) async {
    try {
      Logger.instance.chat('Creating new chat session');

      // Validate userId
      if (userId.isEmpty) {
        throw Exception('User ID cannot be empty. User must be logged in.');
      }

      final sessionData = {
        'user_id': userId,
        'title': title,
        'module': module,
        'created_at': DateTime.now().toIso8601String(),
        'updated_at': DateTime.now().toIso8601String(),
      };

      final response = await _supabase.insert(
        table: 'chat_sessions',
        data: sessionData,
      );

      Logger.instance.chat('Chat session created: ${response['id']}');
      return response;
    } catch (e) {
      Logger.instance.error('Failed to create chat session', e);
      rethrow;
    }
  }

  /// Get all sessions for a user
  Future<List<Map<String, dynamic>>> getSessions(String userId) async {
    try {
      Logger.instance.chat('Getting sessions for user: $userId');

      final sessions = await _supabase.query(
        table: 'chat_sessions',
        filters: {'user_id': userId},
        orderBy: 'updated_at desc',
        limit: 50,
      );

      Logger.instance.chat('Retrieved ${sessions.length} sessions');
      return sessions;
    } catch (e) {
      Logger.instance.error('Failed to get sessions', e);
      return [];
    }
  }

  /// Get messages for a session
  Future<List<Map<String, dynamic>>> getMessages(String sessionId) async {
    try {
      Logger.instance.chat('Getting messages for session: $sessionId');

      final messages = await _supabase.query(
        table: 'chat_messages',
        filters: {'session_id': sessionId},
        orderBy: 'created_at',
      );

      Logger.instance.chat('Retrieved ${messages.length} messages');
      return messages;
    } catch (e) {
      Logger.instance.error('Failed to get messages', e);
      return [];
    }
  }

  /// Delete a session
  Future<void> deleteSession(String sessionId) async {
    try {
      Logger.instance.chat('Deleting session: $sessionId');

      // Delete all messages first
      await _supabase.delete(table: 'chat_messages', id: sessionId);

      // Delete session
      await _supabase.delete(table: 'chat_sessions', id: sessionId);

      Logger.instance.chat('Session deleted successfully');
    } catch (e) {
      Logger.instance.error('Failed to delete session', e);
      rethrow;
    }
  }

  /// Update session title
  Future<void> updateSessionTitle(String sessionId, String newTitle) async {
    try {
      Logger.instance.chat('Updating session title');

      await _supabase.update(
        table: 'chat_sessions',
        id: sessionId,
        data: {
          'title': newTitle,
          'updated_at': DateTime.now().toIso8601String(),
        },
      );

      Logger.instance.chat('Session title updated');
    } catch (e) {
      Logger.instance.error('Failed to update session title', e);
      rethrow;
    }
  }
}
