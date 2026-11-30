import 'dart:io';
import 'dart:typed_data';
import 'package:http/http.dart' as http;
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:t_store/core/network/network_connectivity_service.dart';
import 'package:t_store/core/supabase/supabase_config.dart';

/// HTTP Client that monitors Supabase requests and reports connection state
class SupabaseConnectivityHttpClient extends http.BaseClient {
  final http.Client _inner;
  SupabaseConnectivityHttpClient([http.Client? inner])
      : _inner = inner ?? http.Client();

  @override
  Future<http.StreamedResponse> send(http.BaseRequest request) async {
    try {
      final response = await _inner.send(request);
      if (response.statusCode < 500) {
        NetworkConnectivityService.instance.reportSuccessfulConnection();
      }
      return response;
    } catch (e) {
      final errStr = e.toString().toLowerCase();
      if (e is SocketException ||
          errStr.contains('socketexception') ||
          errStr.contains('failed host lookup') ||
          errStr.contains('connection refused') ||
          errStr.contains('network is unreachable') ||
          errStr.contains('clientexception') ||
          errStr.contains('errno = 8')) {
        NetworkConnectivityService.instance.reportConnectionFailure();
      }
      rethrow;
    }
  }

  @override
  void close() {
    _inner.close();
    super.close();
  }
}

/// Supabase Service - Singleton class for Supabase operations
class SupabaseService {
  static SupabaseService? _instance;
  static SupabaseClient? _client;

  SupabaseService._();

  static SupabaseService get instance {
    _instance ??= SupabaseService._();
    return _instance!;
  }

  static Future<void>? _initFuture;

  /// Initialize Supabase - Call this in main()
  static Future<void> initialize() {
    _initFuture ??= _doInitialize();
    return _initFuture!;
  }

  static Future<void> _doInitialize() async {
    try {
      await Supabase.initialize(
        url: SupabaseConfig.supabaseUrl,
        publishableKey: SupabaseConfig.supabaseAnonKey,
        httpClient: SupabaseConnectivityHttpClient(),
        authOptions: const FlutterAuthClientOptions(
          authFlowType: AuthFlowType.pkce,
        ),
        realtimeClientOptions: const RealtimeClientOptions(
          logLevel: RealtimeLogLevel.info,
        ),
      );
      _client = Supabase.instance.client;
    } catch (_) {
      try {
        _client = Supabase.instance.client;
      } catch (_) {}
    }
  }

  /// Ensure Supabase is fully initialized before making a call
  static Future<void> ensureInitialized({
    Duration timeout = const Duration(seconds: 4),
  }) async {
    if (_client != null) return;
    if (_initFuture != null) {
      try {
        await _initFuture!.timeout(timeout);
      } catch (_) {}
    }
    if (_client == null) {
      try {
        _client = Supabase.instance.client;
      } catch (_) {}
    }
  }

  /// Get Supabase Client
  SupabaseClient get client {
    if (_client == null) {
      try {
        _client = Supabase.instance.client;
      } catch (_) {}
    }
    if (_client == null) {
      throw Exception(
        'Supabase not initialized. Call SupabaseService.initialize() first.',
      );
    }
    return _client!;
  }

  /// Get current user
  User? get currentUser {
    try {
      return _client?.auth.currentUser;
    } catch (_) {
      return null;
    }
  }

  /// Check if user is logged in
  bool get isLoggedIn {
    try {
      return currentUser != null;
    } catch (_) {
      return false;
    }
  }

  /// Get current session
  Session? get currentSession {
    try {
      return _client?.auth.currentSession;
    } catch (_) {
      return null;
    }
  }

  /// Auth state changes stream
  Stream<AuthState> get authStateChanges => client.auth.onAuthStateChange;

  // ============== AUTH METHODS ==============

  /// Sign up with phone number or email and password
  Future<AuthResponse> signUp({
    String? email,
    String? phone,
    required String password,
    Map<String, dynamic>? data,
  }) async {
    if (phone != null &&
        phone.trim().isNotEmpty &&
        (email == null || email.trim().isEmpty)) {
      return await client.auth.signUp(
        phone: phone.trim(),
        password: password,
        data: data,
      );
    }
    return await client.auth.signUp(
      email: email?.trim(),
      password: password,
      data: data,
    );
  }

  /// Sign in with phone number or email and password
  Future<AuthResponse> signIn({
    String? phone,
    String? email,
    required String password,
  }) async {
    if (phone != null && phone.trim().isNotEmpty) {
      return await client.auth.signInWithPassword(
        phone: phone.trim(),
        password: password,
      );
    }
    return await client.auth.signInWithPassword(
      email: email?.trim(),
      password: password,
    );
  }

  /// Resolves a user's email by their registered phone number via the
  /// `get_email_by_phone` RPC. Returns `null` if unavailable or not found.
  Future<String?> resolveEmailByPhone(String phone) async {
    try {
      final result = await client.rpc(
        'get_email_by_phone',
        params: {'phone_input': phone},
      );
      if (result is String && result.trim().isNotEmpty) {
        return result.trim();
      }
      return null;
    } catch (_) {
      return null;
    }
  }

  /// Sign in with Google
  Future<bool> signInWithGoogle() async {
    return await client.auth.signInWithOAuth(
      OAuthProvider.google,
      redirectTo: 'io.supabase.tstore://login-callback/',
    );
  }

  /// Sign in with Facebook
  Future<bool> signInWithFacebook() async {
    return await client.auth.signInWithOAuth(
      OAuthProvider.facebook,
      redirectTo: 'io.supabase.tstore://login-callback/',
    );
  }

  /// Sign in with Apple
  Future<bool> signInWithApple() async {
    return await client.auth.signInWithOAuth(
      OAuthProvider.apple,
      redirectTo: 'io.supabase.tstore://login-callback/',
    );
  }

  /// Sign out
  Future<void> signOut() async {
    await client.auth.signOut();
  }

  /// Reset password
  Future<void> resetPassword(String email) async {
    await client.auth.resetPasswordForEmail(email);
  }

  /// Update password
  Future<UserResponse> updatePassword(String newPassword) async {
    return await client.auth.updateUser(UserAttributes(password: newPassword));
  }

  /// Update user data
  Future<UserResponse> updateUser({
    String? email,
    String? password,
    Map<String, dynamic>? data,
  }) async {
    return await client.auth.updateUser(
      UserAttributes(email: email, password: password, data: data),
    );
  }

  /// Resend confirmation email
  Future<ResendResponse> resendConfirmation(String email) async {
    return await client.auth.resend(type: OtpType.signup, email: email);
  }

  // ============== DATABASE METHODS ==============

  /// Get data from table
  Future<List<Map<String, dynamic>>> getAll(
    String table, {
    String? select,
    Map<String, dynamic>? filters,
    String? orderBy,
    bool ascending = true,
    int? limit,
    int? offset,
  }) async {
    var query = client.from(table).select(select ?? '*');

    if (filters != null) {
      filters.forEach((key, value) {
        query = query.eq(key, value);
      });
    }

    // Chain the transformations
    dynamic result = query;

    if (orderBy != null) {
      result = result.order(orderBy, ascending: ascending);
    }

    if (limit != null) {
      result = result.limit(limit);
    }

    if (offset != null) {
      result = result.range(offset, offset + (limit ?? 10) - 1);
    }

    final response = await result;
    return List<Map<String, dynamic>>.from(response);
  }

  /// Get single record by ID
  Future<Map<String, dynamic>?> getById(String table, String id) async {
    final response = await client
        .from(table)
        .select()
        .eq('id', id)
        .maybeSingle();
    return response;
  }

  /// Insert data
  Future<Map<String, dynamic>> insert(
    String table,
    Map<String, dynamic> data,
  ) async {
    final response = await client.from(table).insert(data).select().single();
    return response;
  }

  /// Update data
  Future<Map<String, dynamic>> update(
    String table,
    String id,
    Map<String, dynamic> data,
  ) async {
    final response = await client
        .from(table)
        .update(data)
        .eq('id', id)
        .select()
        .single();
    return response;
  }

  /// Upsert data (insert or update)
  Future<Map<String, dynamic>> upsert(
    String table,
    Map<String, dynamic> data,
  ) async {
    final response = await client.from(table).upsert(data).select().single();
    return response;
  }

  /// Delete data
  Future<void> delete(String table, String id) async {
    await client.from(table).delete().eq('id', id);
  }

  /// Delete with filter
  Future<void> deleteWhere(String table, Map<String, dynamic> filters) async {
    var query = client.from(table).delete();
    filters.forEach((key, value) {
      query = query.eq(key, value);
    });
    await query;
  }

  // ============== STORAGE METHODS ==============

  /// Upload file and return public URL (for public buckets).
  Future<String> uploadFile(
    String bucket,
    String path,
    List<int> fileBytes, {
    String? contentType,
  }) async {
    await client.storage.from(bucket).uploadBinary(
      path,
      Uint8List.fromList(fileBytes),
      fileOptions: FileOptions(contentType: contentType, upsert: true),
    );
    return client.storage.from(bucket).getPublicUrl(path);
  }

  /// Upload file into a private bucket (`payment-receipts`, `chat-attachments`)
  /// and return the stored object path for dashboard signed-URL resolution.
  Future<String> uploadPrivateFile(
    String bucket,
    String path,
    List<int> fileBytes, {
    String? contentType,
  }) async {
    await client.storage.from(bucket).uploadBinary(
      path,
      Uint8List.fromList(fileBytes),
      fileOptions: FileOptions(contentType: contentType, upsert: true),
    );
    return path;
  }

  /// Get public URL
  String getPublicUrl(String bucket, String path) {
    return client.storage.from(bucket).getPublicUrl(path);
  }

  /// Delete file
  Future<void> deleteFile(String bucket, String path) async {
    await client.storage.from(bucket).remove([path]);
  }

  // ============== REALTIME METHODS ==============

  /// Subscribe to table changes
  RealtimeChannel subscribeToTable(
    String table, {
    required void Function(PostgresChangePayload payload) onInsert,
    void Function(PostgresChangePayload payload)? onUpdate,
    void Function(PostgresChangePayload payload)? onDelete,
    Map<String, String>? filter,
  }) {
    final channel = client.channel('public:$table');

    channel.onPostgresChanges(
      event: PostgresChangeEvent.insert,
      schema: 'public',
      table: table,
      filter: filter != null
          ? PostgresChangeFilter(
              type: PostgresChangeFilterType.eq,
              column: filter.keys.first,
              value: filter.values.first,
            )
          : null,
      callback: onInsert,
    );

    if (onUpdate != null) {
      channel.onPostgresChanges(
        event: PostgresChangeEvent.update,
        schema: 'public',
        table: table,
        callback: onUpdate,
      );
    }

    if (onDelete != null) {
      channel.onPostgresChanges(
        event: PostgresChangeEvent.delete,
        schema: 'public',
        table: table,
        callback: onDelete,
      );
    }

    channel.subscribe();
    return channel;
  }

  /// Unsubscribe from channel
  Future<void> unsubscribe(RealtimeChannel channel) async {
    await client.removeChannel(channel);
  }
}
