import 'dart:async';
import 'package:dartz/dartz.dart';
import 'package:t_store/core/supabase/supabase_config.dart';
import 'package:t_store/core/supabase/supabase_exception.dart';
import 'package:t_store/core/supabase/supabase_service.dart';
import 'package:t_store/core/supabase/supabase_tables.dart';
import 'package:t_store/features/chat/data/models/chat_message_model.dart';
import 'package:t_store/features/chat/domain/entities/chat_message_entity.dart';
import 'package:t_store/features/chat/domain/repositories/chat_repository.dart';

class ChatRepositoryImpl implements ChatRepository {
  final SupabaseService supabaseService;
  StreamController<ChatMessageEntity>? _messagesController;
  String? _activeConversationId;

  ChatRepositoryImpl({required this.supabaseService});

  String get _userId => supabaseService.currentUser?.id ?? '';

  static const String defaultSupportUserId =
      '00000000-0000-0000-0000-000000000001';

  Future<String?> _findOrReuseConversationId() async {
    if (_userId.isEmpty) return null;
    if (_activeConversationId != null) return _activeConversationId;
    try {
      final conv = await supabaseService.client
          .from(SupabaseTables.supportConversations)
          .select('id, assigned_admin_id')
          .eq('customer_id', _userId)
          .neq('status', 'closed')
          .order('last_message_at', ascending: false)
          .limit(1)
          .maybeSingle();

      if (conv != null && conv['id'] != null) {
        _activeConversationId = conv['id'] as String;
        return _activeConversationId;
      }
    } catch (_) {}
    return null;
  }

  /// Resolves designated support/staff ID (`support_conversations.assigned_admin_id` or staff profile),
  /// avoiding arbitrary customer IDs so support messages always route to store staff.
  Future<String> _resolveTargetUserId(String targetId) async {
    if (targetId != defaultSupportUserId && targetId.isNotEmpty) {
      return targetId;
    }

    try {
      final conv = await supabaseService.client
          .from(SupabaseTables.supportConversations)
          .select('id, assigned_admin_id')
          .eq('customer_id', _userId)
          .order('last_message_at', ascending: false)
          .limit(1)
          .maybeSingle();

      if (conv != null) {
        _activeConversationId ??= conv['id'] as String?;
        final assigned = conv['assigned_admin_id'] as String?;
        if (assigned != null && assigned.isNotEmpty) {
          return assigned;
        }
      }

      final staffProfile = await supabaseService.client
          .from(SupabaseTables.profiles)
          .select('id')
          .inFilter(SupabaseColumns.role, [
            'support_agent',
            'store_manager',
            'super_admin',
            'order_operator',
          ])
          .eq(SupabaseColumns.isBlocked, false)
          .neq(SupabaseColumns.id, _userId)
          .limit(1)
          .maybeSingle();

      if (staffProfile != null && staffProfile['id'] != null) {
        return staffProfile['id'] as String;
      }
    } catch (_) {}

    return _userId;
  }

  @override
  Future<Either<String, List<ChatMessageEntity>>> getMessages({
    required String otherUserId,
    int page = 0,
    int limit = 50,
  }) async {
    try {
      if (_userId.isEmpty) {
        return const Left('يرجى تسجيل الدخول أولاً');
      }

      final convId = await _findOrReuseConversationId();
      final from = page * limit;
      final to = from + limit - 1;

      dynamic response;
      if (convId != null) {
        response = await supabaseService.client
            .from(SupabaseTables.chatMessages)
            .select('*, sender:profiles!sender_id(full_name, avatar_url)')
            .eq(SupabaseColumns.conversationId, convId)
            .order(SupabaseColumns.createdAt, ascending: false)
            .range(from, to);
      } else {
        final resolvedOtherId = await _resolveTargetUserId(otherUserId);
        response = await supabaseService.client
            .from(SupabaseTables.chatMessages)
            .select('*, sender:profiles!sender_id(full_name, avatar_url)')
            .or(
              'and(sender_id.eq.$_userId,receiver_id.eq.$resolvedOtherId),and(sender_id.eq.$resolvedOtherId,receiver_id.eq.$_userId)',
            )
            .order(SupabaseColumns.createdAt, ascending: false)
            .range(from, to);
      }

      final messages = (response as List)
          .map(
            (json) => ChatMessageModel.fromJson(json as Map<String, dynamic>),
          )
          .toList();

      return Right(messages);
    } catch (e) {
      return Left(SupabaseException.format(e));
    }
  }

  @override
  Future<Either<String, ChatMessageEntity>> sendMessage({
    required String receiverId,
    required String content,
    MessageType messageType = MessageType.text,
    String? attachmentUrl,
  }) async {
    try {
      if (_userId.isEmpty) {
        return const Left('يرجى تسجيل الدخول أولاً');
      }

      final resolvedReceiverId = await _resolveTargetUserId(receiverId);
      final convId = await _findOrReuseConversationId();

      final response = await supabaseService.client
          .from(SupabaseTables.chatMessages)
          .insert({
            if (convId != null) SupabaseColumns.conversationId: convId,
            SupabaseColumns.senderId: _userId,
            SupabaseColumns.receiverId: resolvedReceiverId,
            SupabaseColumns.content: content,
            SupabaseColumns.messageType: messageType.name,
            if (attachmentUrl != null)
              SupabaseColumns.attachmentUrl: attachmentUrl,
          })
          .select('*, sender:profiles!sender_id(full_name, avatar_url)')
          .single();

      _activeConversationId ??=
          response[SupabaseColumns.conversationId] as String?;

      return Right(ChatMessageModel.fromJson(response));
    } catch (e) {
      return Left(SupabaseException.format(e));
    }
  }

  @override
  Future<Either<String, String>> uploadAttachment({
    required String fileName,
    required List<int> fileBytes,
  }) async {
    try {
      if (_userId.isEmpty) {
        return const Left('يرجى تسجيل الدخول أولاً');
      }
      final safeName = fileName.replaceAll(RegExp(r'[^a-zA-Z0-9._-]'), '_');
      final path =
          '$_userId/${DateTime.now().millisecondsSinceEpoch}_$safeName';
      final ext = safeName.toLowerCase();
      final contentType = ext.endsWith('.png') ? 'image/png' : 'image/jpeg';

      final storedPath = await supabaseService.uploadPrivateFile(
        SupabaseConfig.chatAttachmentsBucket,
        path,
        fileBytes,
        contentType: contentType,
      );
      return Right(storedPath);
    } catch (e) {
      return Left(SupabaseException.format(e));
    }
  }

  @override
  Future<Either<String, void>> markAsRead(String messageId) async {
    try {
      await supabaseService.client
          .from(SupabaseTables.chatMessages)
          .update({SupabaseColumns.isRead: true})
          .eq(SupabaseColumns.id, messageId)
          .eq(SupabaseColumns.receiverId, _userId);

      return const Right(null);
    } catch (e) {
      return Left(SupabaseException.format(e));
    }
  }

  @override
  Future<Either<String, void>> markAllAsRead(String senderId) async {
    try {
      final convId = await _findOrReuseConversationId();
      if (convId != null) {
        await supabaseService.client
            .from(SupabaseTables.chatMessages)
            .update({SupabaseColumns.isRead: true})
            .eq(SupabaseColumns.conversationId, convId)
            .neq(SupabaseColumns.senderId, _userId)
            .eq(SupabaseColumns.isRead, false);

        await supabaseService.client
            .from(SupabaseTables.supportConversations)
            .update({SupabaseColumns.unreadCustomerCount: 0})
            .eq(SupabaseColumns.id, convId);
      } else {
        final resolvedSenderId = await _resolveTargetUserId(senderId);
        await supabaseService.client
            .from(SupabaseTables.chatMessages)
            .update({SupabaseColumns.isRead: true})
            .eq(SupabaseColumns.senderId, resolvedSenderId)
            .eq(SupabaseColumns.receiverId, _userId)
            .eq(SupabaseColumns.isRead, false);
      }

      return const Right(null);
    } catch (e) {
      return Left(SupabaseException.format(e));
    }
  }

  @override
  Stream<ChatMessageEntity> get messagesStream {
    if (_userId.isEmpty) {
      return const Stream.empty();
    }

    _messagesController?.close();
    _messagesController = StreamController<ChatMessageEntity>.broadcast();

    supabaseService.client
        .from(SupabaseTables.chatMessages)
        .stream(primaryKey: ['id'])
        .eq(SupabaseColumns.receiverId, _userId)
        .listen((data) async {
          for (final item in data) {
            try {
              final response = await supabaseService.client
                  .from(SupabaseTables.chatMessages)
                  .select('*, sender:profiles!sender_id(full_name, avatar_url)')
                  .eq(SupabaseColumns.id, item['id'])
                  .single();
              _messagesController?.add(ChatMessageModel.fromJson(response));
            } catch (_) {}
          }
        });

    return _messagesController!.stream;
  }

  @override
  Future<Either<String, int>> getUnreadCount() async {
    try {
      if (_userId.isEmpty) {
        return const Right(0);
      }

      final conv = await supabaseService.client
          .from(SupabaseTables.supportConversations)
          .select(SupabaseColumns.unreadCustomerCount)
          .eq('customer_id', _userId)
          .maybeSingle();

      if (conv != null && conv[SupabaseColumns.unreadCustomerCount] != null) {
        return Right(conv[SupabaseColumns.unreadCustomerCount] as int);
      }

      final response = await supabaseService.client
          .from(SupabaseTables.chatMessages)
          .select('id')
          .eq(SupabaseColumns.receiverId, _userId)
          .eq(SupabaseColumns.isRead, false);

      return Right((response as List).length);
    } catch (e) {
      return Left(SupabaseException.format(e));
    }
  }
}
