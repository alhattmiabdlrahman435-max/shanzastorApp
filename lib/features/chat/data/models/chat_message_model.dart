import 'package:t_store/features/chat/domain/entities/chat_message_entity.dart';

class ChatMessageModel extends ChatMessageEntity {
  const ChatMessageModel({
    required super.id,
    super.conversationId,
    required super.senderId,
    required super.receiverId,
    required super.content,
    super.messageType,
    super.attachmentUrl,
    super.isRead,
    super.createdAt,
    super.senderName,
    super.senderAvatar,
  });

  factory ChatMessageModel.fromJson(Map<String, dynamic> json) {
    final senderMap = json['sender'] as Map<String, dynamic>?;
    return ChatMessageModel(
      id: json['id'] as String,
      conversationId: json['conversation_id'] as String?,
      senderId: json['sender_id'] as String,
      receiverId: json['receiver_id'] as String,
      content: json['content'] as String,
      messageType: _parseMessageType(json['message_type'] as String?),
      attachmentUrl: json['attachment_url'] as String?,
      isRead: json['is_read'] as bool? ?? false,
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'] as String)
          : null,
      senderName: senderMap?['full_name'] as String?,
      senderAvatar: senderMap?['avatar_url'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      if (conversationId != null) 'conversation_id': conversationId,
      'sender_id': senderId,
      'receiver_id': receiverId,
      'content': content,
      'message_type': messageType.name,
      if (attachmentUrl != null) 'attachment_url': attachmentUrl,
      'is_read': isRead,
    };
  }

  static MessageType _parseMessageType(String? type) {
    switch (type) {
      case 'image':
        return MessageType.image;
      case 'system':
        return MessageType.system;
      default:
        return MessageType.text;
    }
  }
}

class SupportConversationModel extends SupportConversationEntity {
  const SupportConversationModel({
    required super.id,
    required super.customerId,
    super.assignedAdminId,
    super.orderId,
    super.status,
    super.priority,
    super.lastMessagePreview,
    super.unreadAdminCount,
    super.unreadCustomerCount,
    super.lastMessageAt,
    super.createdAt,
    super.updatedAt,
  });

  factory SupportConversationModel.fromJson(Map<String, dynamic> json) {
    return SupportConversationModel(
      id: json['id'] as String,
      customerId: json['customer_id'] as String,
      assignedAdminId: json['assigned_admin_id'] as String?,
      orderId: json['order_id'] as String?,
      status: json['status'] as String? ?? 'open',
      priority: json['priority'] as String? ?? 'normal',
      lastMessagePreview: json['last_message_preview'] as String?,
      unreadAdminCount: json['unread_admin_count'] as int? ?? 0,
      unreadCustomerCount: json['unread_customer_count'] as int? ?? 0,
      lastMessageAt: json['last_message_at'] != null
          ? DateTime.parse(json['last_message_at'] as String)
          : null,
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'] as String)
          : null,
      updatedAt: json['updated_at'] != null
          ? DateTime.parse(json['updated_at'] as String)
          : null,
    );
  }
}
