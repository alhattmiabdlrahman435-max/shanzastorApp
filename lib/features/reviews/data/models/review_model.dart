import 'package:t_store/features/reviews/domain/entities/review_entity.dart';

class ReviewModel extends ReviewEntity {
  const ReviewModel({
    required super.id,
    required super.userId,
    required super.productId,
    required super.rating,
    super.title,
    super.comment,
    super.images,
    super.isVerifiedPurchase,
    super.helpfulCount,
    super.adminReply,
    super.repliedBy,
    super.repliedAt,
    super.isApproved,
    super.isHidden,
    super.createdAt,
    super.updatedAt,
    super.userName,
    super.userAvatar,
  });

  factory ReviewModel.fromJson(Map<String, dynamic> json) {
    final profileMap = json['profiles'] as Map<String, dynamic>?;
    return ReviewModel(
      id: json['id'] as String,
      userId: json['user_id'] as String,
      productId: json['product_id'] as String,
      rating: json['rating'] as int,
      title: json['title'] as String?,
      comment: json['comment'] as String?,
      images: json['images'] != null
          ? List<String>.from(json['images'] as List)
          : null,
      isVerifiedPurchase: json['is_verified_purchase'] as bool? ?? false,
      helpfulCount: json['helpful_count'] as int? ?? 0,
      adminReply: json['admin_reply'] as String?,
      repliedBy: json['replied_by'] as String?,
      repliedAt: json['replied_at'] != null
          ? DateTime.parse(json['replied_at'] as String)
          : null,
      isApproved: json['is_approved'] as bool? ?? true,
      isHidden: json['is_hidden'] as bool? ?? false,
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'] as String)
          : null,
      updatedAt: json['updated_at'] != null
          ? DateTime.parse(json['updated_at'] as String)
          : null,
      userName: profileMap?['full_name'] as String?,
      userAvatar: profileMap?['avatar_url'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'user_id': userId,
      'product_id': productId,
      'rating': rating,
      'title': title,
      'comment': comment,
      'images': images,
    };
  }
}
