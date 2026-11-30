import 'package:equatable/equatable.dart';

class ReviewEntity extends Equatable {
  final String id;
  final String userId;
  final String productId;
  final int rating;
  final String? title;
  final String? comment;
  final List<String>? images;
  final bool isVerifiedPurchase;
  final int helpfulCount;
  final String? adminReply;
  final String? repliedBy;
  final DateTime? repliedAt;
  final bool isApproved;
  final bool isHidden;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  // Joined data
  final String? userName;
  final String? userAvatar;

  const ReviewEntity({
    required this.id,
    required this.userId,
    required this.productId,
    required this.rating,
    this.title,
    this.comment,
    this.images,
    this.isVerifiedPurchase = false,
    this.helpfulCount = 0,
    this.adminReply,
    this.repliedBy,
    this.repliedAt,
    this.isApproved = true,
    this.isHidden = false,
    this.createdAt,
    this.updatedAt,
    this.userName,
    this.userAvatar,
  });

  bool get hasAdminReply =>
      adminReply != null && adminReply!.trim().isNotEmpty;

  @override
  List<Object?> get props => [
    id,
    userId,
    productId,
    rating,
    title,
    comment,
    images,
    isVerifiedPurchase,
    helpfulCount,
    adminReply,
    repliedBy,
    repliedAt,
    isApproved,
    isHidden,
    createdAt,
    updatedAt,
  ];

  ReviewEntity copyWith({
    String? id,
    String? userId,
    String? productId,
    int? rating,
    String? title,
    String? comment,
    List<String>? images,
    bool? isVerifiedPurchase,
    int? helpfulCount,
    String? adminReply,
    String? repliedBy,
    DateTime? repliedAt,
    bool? isApproved,
    bool? isHidden,
    DateTime? createdAt,
    DateTime? updatedAt,
    String? userName,
    String? userAvatar,
  }) {
    return ReviewEntity(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      productId: productId ?? this.productId,
      rating: rating ?? this.rating,
      title: title ?? this.title,
      comment: comment ?? this.comment,
      images: images ?? this.images,
      isVerifiedPurchase: isVerifiedPurchase ?? this.isVerifiedPurchase,
      helpfulCount: helpfulCount ?? this.helpfulCount,
      adminReply: adminReply ?? this.adminReply,
      repliedBy: repliedBy ?? this.repliedBy,
      repliedAt: repliedAt ?? this.repliedAt,
      isApproved: isApproved ?? this.isApproved,
      isHidden: isHidden ?? this.isHidden,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      userName: userName ?? this.userName,
      userAvatar: userAvatar ?? this.userAvatar,
    );
  }
}

class ProductReviewStats extends Equatable {
  final double averageRating;
  final int totalReviews;
  final Map<int, int> ratingDistribution;

  const ProductReviewStats({
    required this.averageRating,
    required this.totalReviews,
    required this.ratingDistribution,
  });

  int get fiveStarCount => ratingDistribution[5] ?? 0;
  int get fourStarCount => ratingDistribution[4] ?? 0;
  int get threeStarCount => ratingDistribution[3] ?? 0;
  int get twoStarCount => ratingDistribution[2] ?? 0;
  int get oneStarCount => ratingDistribution[1] ?? 0;

  double getPercentage(int stars) {
    if (totalReviews == 0) return 0;
    return (ratingDistribution[stars] ?? 0) / totalReviews * 100;
  }

  @override
  List<Object?> get props => [averageRating, totalReviews, ratingDistribution];
}
