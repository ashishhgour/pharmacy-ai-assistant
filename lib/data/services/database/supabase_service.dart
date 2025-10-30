import 'dart:typed_data';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../../core/config/app_config.dart';
import '../../../core/utils/logger.dart';

class SupabaseService {
  static final SupabaseService _instance = SupabaseService._internal();
  factory SupabaseService() => _instance;

  SupabaseService._internal();

  SupabaseClient? _client;
  User? _currentUser;

  SupabaseClient get client {
    if (_client == null) {
      throw Exception('Supabase not initialized. Call initialize() first.');
    }
    return _client!;
  }

  User? get currentUser => _currentUser;
  bool get isAuthenticated => _currentUser != null;

  Future<void> initialize() async {
    try {
      final appConfig = AppConfig.instance;

      if (appConfig.supabaseUrl.isEmpty || appConfig.supabaseAnonKey.isEmpty) {
        Logger.instance.warning(
          'Supabase credentials not configured. Skipping initialization.',
        );
        return;
      }

      // Check if Supabase is already initialized
      try {
        // Try to get the client - if it works, Supabase is already initialized
        _client = Supabase.instance.client;
        Logger.instance.database('Using existing Supabase instance');
      } catch (e) {
        // Not initialized yet, so initialize it
        await Supabase.initialize(
          url: appConfig.supabaseUrl,
          anonKey: appConfig.supabaseAnonKey,
          debug: appConfig.enableDebugLogging,
        );

        _client = Supabase.instance.client;

        // Listen to auth state changes
        _client!.auth.onAuthStateChange.listen((data) {
          final AuthChangeEvent event = data.event;
          if (event == AuthChangeEvent.signedIn) {
            _currentUser = data.session?.user;
            Logger.instance.auth('User signed in: ${_currentUser?.email}');
          } else if (event == AuthChangeEvent.signedOut) {
            _currentUser = null;
            Logger.instance.auth('User signed out');
          }
        });
      }

      // Set current user
      _currentUser = _client!.auth.currentUser;

      Logger.instance.database('Supabase initialized successfully');
    } catch (e) {
      Logger.instance.error('Failed to initialize Supabase', e);
      rethrow;
    }
  }

  // Authentication Methods
  Future<AuthResponse> signUp({
    required String email,
    required String password,
    Map<String, dynamic>? data,
  }) async {
    try {
      Logger.instance.auth('Signing up user: $email');

      final response = await client.auth.signUp(
        email: email,
        password: password,
        data: data,
      );

      if (response.user != null) {
        _currentUser = response.user;
        Logger.instance.auth('Sign up successful: ${response.user?.email}');
      }

      return response;
    } catch (e) {
      Logger.instance.error('Sign up failed', e);
      rethrow;
    }
  }

  Future<AuthResponse> signIn({
    required String email,
    required String password,
  }) async {
    try {
      Logger.instance.auth('Signing in user: $email');

      final response = await client.auth.signInWithPassword(
        email: email,
        password: password,
      );

      if (response.user != null) {
        _currentUser = response.user;
        Logger.instance.auth('Sign in successful: ${response.user?.email}');
      }

      return response;
    } catch (e) {
      Logger.instance.error('Sign in failed', e);
      rethrow;
    }
  }

  Future<void> signOut() async {
    try {
      Logger.instance.auth('Signing out user');
      await client.auth.signOut();
      _currentUser = null;
      Logger.instance.auth('Sign out successful');
    } catch (e) {
      Logger.instance.error('Sign out failed', e);
      rethrow;
    }
  }

  Future<void> resetPassword(String email) async {
    try {
      Logger.instance.auth('Resetting password for: $email');
      await client.auth.resetPasswordForEmail(email);
      Logger.instance.auth('Password reset email sent');
    } catch (e) {
      Logger.instance.error('Password reset failed', e);
      rethrow;
    }
  }

  Future<void> updatePassword(String newPassword) async {
    try {
      Logger.instance.auth('Updating password');
      await client.auth.updateUser(UserAttributes(password: newPassword));
      Logger.instance.auth('Password updated successfully');
    } catch (e) {
      Logger.instance.error('Password update failed', e);
      rethrow;
    }
  }

  // Database Methods
  Future<List<Map<String, dynamic>>> query({
    required String table,
    String? select,
    Map<String, dynamic>? filters,
    String? orderBy,
    int? limit,
  }) async {
    try {
      Logger.instance.database('Querying table: $table');

      // Start with select
      dynamic queryBuilder = client.from(table).select(select ?? '*');

      // Apply filters
      if (filters != null) {
        filters.forEach((key, value) {
          queryBuilder = queryBuilder.eq(key, value);
        });
      }

      // Apply ordering
      if (orderBy != null) {
        // Parse orderBy string (format: "column" or "column desc")
        final parts = orderBy.split(' ');
        final column = parts[0];
        final ascending = parts.length == 1 || parts[1].toLowerCase() != 'desc';

        if (ascending) {
          queryBuilder = queryBuilder.order(column);
        } else {
          queryBuilder = queryBuilder.order(column, ascending: false);
        }
      }

      // Apply limit
      if (limit != null) {
        queryBuilder = queryBuilder.limit(limit);
      }

      final response = await queryBuilder;

      Logger.instance.database('Query result: ${response.length} rows');
      return List<Map<String, dynamic>>.from(response);
    } catch (e) {
      Logger.instance.error('Query failed', e);
      rethrow;
    }
  }

  Future<Map<String, dynamic>?> findById({
    required String table,
    required String id,
  }) async {
    try {
      Logger.instance.database('Finding by id: $id in table: $table');

      final response = await client
          .from(table)
          .select()
          .eq('id', id)
          .maybeSingle();

      Logger.instance.database(
        'Find result: ${response != null ? 'found' : 'not found'}',
      );
      return response;
    } catch (e) {
      Logger.instance.error('Find by id failed', e);
      rethrow;
    }
  }

  Future<Map<String, dynamic>> insert({
    required String table,
    required Map<String, dynamic> data,
  }) async {
    try {
      Logger.instance.database('Inserting into table: $table');

      final response = await client.from(table).insert(data).select().single();

      Logger.instance.database('Insert successful: id=${response['id']}');
      return response;
    } catch (e) {
      Logger.instance.error('Insert failed', e);
      rethrow;
    }
  }

  Future<Map<String, dynamic>> update({
    required String table,
    required String id,
    required Map<String, dynamic> data,
  }) async {
    try {
      Logger.instance.database('Updating id: $id in table: $table');

      final response = await client
          .from(table)
          .update(data)
          .eq('id', id)
          .select()
          .single();

      Logger.instance.database('Update successful');
      return response;
    } catch (e) {
      Logger.instance.error('Update failed', e);
      rethrow;
    }
  }

  Future<void> delete({required String table, required String id}) async {
    try {
      Logger.instance.database('Deleting id: $id from table: $table');

      await client.from(table).delete().eq('id', id);

      Logger.instance.database('Delete successful');
    } catch (e) {
      Logger.instance.error('Delete failed', e);
      rethrow;
    }
  }

  // Storage Methods
  Future<String> uploadFile({
    required String bucket,
    required String path,
    required Uint8List fileData,
    String? contentType,
  }) async {
    try {
      Logger.instance.database('Uploading file to bucket: $bucket');

      await client.storage
          .from(bucket)
          .uploadBinary(
            path,
            fileData,
            fileOptions: FileOptions(contentType: contentType),
          );

      final publicUrl = client.storage.from(bucket).getPublicUrl(path);

      Logger.instance.database('Upload successful: $publicUrl');
      return publicUrl;
    } catch (e) {
      Logger.instance.error('File upload failed', e);
      rethrow;
    }
  }

  Future<String> getPublicUrl(String bucket, String path) async {
    final publicUrl = client.storage.from(bucket).getPublicUrl(path);
    return publicUrl;
  }

  Future<void> deleteFile({
    required String bucket,
    required String path,
  }) async {
    try {
      Logger.instance.database('Deleting file from bucket: $bucket');

      await client.storage.from(bucket).remove([path]);

      Logger.instance.database('File delete successful');
    } catch (e) {
      Logger.instance.error('File delete failed', e);
      rethrow;
    }
  }

  // Real-time Subscriptions
  RealtimeChannel subscribe(String channelName) {
    return client.channel(channelName);
  }

  Future<void> unsubscribe(RealtimeChannel channel) async {
    await client.removeChannel(channel);
  }
}
