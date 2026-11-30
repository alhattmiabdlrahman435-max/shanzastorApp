import 'package:equatable/equatable.dart';

enum MessageType { text, image, system }

class ChatMessageEntity extends Equatable {
  final String id;
  final String? conversationId;
  final String senderId;
  final String receiverId;
  final String content;
  final MessageType messageType;
  final String? attachmentUrl;
  final bool isRead;
  final DateTime? createdAt;

  // Joined data
  final String? senderName;
  final String? senderAvatar;

  const ChatMessageEntity({
    required this.id,
    this.conversationId,
    required this.senderId,
    required this.receiverId,
    required this.content,
    this.messageType = MessageType.text,
    this.attachmentUrl,
    this.isRead = false,
    this.createdAt,
    this.senderName,
    this.senderAvatar,
  });

  bool isFromUser(String userId) => senderId == userId;

  @override
  List<Object?> get props => [
    id,
    conversationId,
    senderId,
    receiverId,
    content,
    messageType,
    attachmentUrl,
    isRead,
    createdAt,
  ];

  ChatMessageEntity copyWith({
    String? id,
    String? conversationId,
    String? senderId,
    String? receiverId,
    String? content,
    MessageType? messageType,
    String? attachmentUrl,
    bool? isRead,
    DateTime? createdAt,
    String? senderName,
    String? senderAvatar,
  }) {
    return ChatMessageEntity(
      id: id ?? this.id,
      conversationId: conversationId ?? this.conversationId,
      senderId: senderId ?? this.senderId,
      receiverId: receiverId ?? this.receiverId,
      content: content ?? this.content,
      messageType: messageType ?? this.messageType,
      attachmentUrl: attachmentUrl ?? this.attachmentUrl,
      isRead: isRead ?? this.isRead,
      createdAt: createdAt ?? this.createdAt,
      senderName: senderName ?? this.senderName,
      senderAvatar: senderAvatar ?? this.senderAvatar,
    );
  }
}

/// Canonical support conversation entity matching `public.support_conversations`.
class SupportConversationEntity extends Equatable {
  final String id;
  final String customerId;
  final String? assignedAdminId;
  final String? orderId;
  final String status;
  final String priority;
  final String? lastMessagePreview;
  final int unreadAdminCount;
  final int unreadCustomerCount;
  final DateTime? lastMessageAt;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  const SupportConversationEntity({
    required this.id,
    required this.customerId,
    this.assignedAdminId,
    this.orderId,
    this.status = 'open',
    this.priority = 'normal',
    this.lastMessagePreview,
    this.unreadAdminCount = 0,
    this.unreadCustomerCount = 0,
    this.lastMessageAt,
    this.createdAt,
    this.updatedAt,
  });

  @override
  List<Object?> get props => [
    id,
    customerId,
    assignedAdminId,
    orderId,
    status,
    priority,
    lastMessagePreview,
    unreadAdminCount,
    unreadCustomerCount,
    lastMessageAt,
    createdAt,
    updatedAt,
  ];
}

class ChatConversationEntity extends Equatable {
  final String oderId; // Legacy alias preserved for existing tests
  final String userId;
  final String supportId;
  final ChatMessageEntity? lastMessage;
  final int unreadCount;
  final DateTime? updatedAt;

  const ChatConversationEntity({
    required this.oderId,
    required this.userId,
    required this.supportId,
    this.lastMessage,
    this.unreadCount = 0,
    this.updatedAt,
  });

  String get orderId => oderId;

  @override
  List<Object?> get props => [
    oderId,
    userId,
    supportId,
    lastMessage,
    unreadCount,
    updatedAt,
  ];
}
