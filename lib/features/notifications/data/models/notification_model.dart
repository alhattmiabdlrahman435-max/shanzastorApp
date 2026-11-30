import 'package:t_store/features/notifications/domain/entities/notification_entity.dart';

class NotificationModel extends NotificationEntity {
  const NotificationModel({
    required super.id,
    required super.userId,
    super.campaignId,
    required super.title,
    required super.body,
    required super.type,
    super.data,
    super.isRead,
    super.createdAt,
  });

  factory NotificationModel.fromJson(Map<String, dynamic> json) {
    return NotificationModel(
      id: json['id'] as String,
      userId: json['user_id'] as String,
      campaignId: json['campaign_id'] as String?,
      title: json['title'] as String,
      body: json['body'] as String,
      type: parseType(json['type'] as String?),
      data: json['data'] as Map<String, dynamic>?,
      isRead: json['is_read'] as bool? ?? false,
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'] as String)
          : null,
    );
  }

  static NotificationType parseType(String? type) {
    switch (type?.toLowerCase()) {
      case 'order':
        return NotificationType.order;
      case 'promotion':
      case 'promo':
        return NotificationType.promotion;
      case 'chat':
        return NotificationType.chat;
      default:
        return NotificationType.system;
    }
  }
}
