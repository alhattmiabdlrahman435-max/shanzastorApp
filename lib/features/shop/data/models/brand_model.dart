import 'package:t_store/core/widgets/app_cached_image.dart';
import 'package:t_store/features/shop/domain/entities/brand_entity.dart';

class BrandModel extends BrandEntity {
  const BrandModel({
    required super.id,
    required super.name,
    super.nameAr,
    super.nameEn,
    super.slug,
    super.description,
    super.logoUrl,
    super.isFeatured,
    super.isActive,
    super.createdAt,
    super.updatedAt,
  });

  factory BrandModel.fromJson(Map<String, dynamic> json) {
    final rawLogo = json['logo_url'] as String?;
    final name = json['name'] as String? ??
        json['name_ar'] as String? ??
        json['name_en'] as String? ??
        '';
    return BrandModel(
      id: json['id'] as String,
      name: name,
      nameAr: json['name_ar'] as String?,
      nameEn: json['name_en'] as String?,
      slug: json['slug'] as String?,
      description: json['description'] as String?,
      logoUrl: rawLogo != null ? AppCachedImage.sanitizeImageUrl(rawLogo) : null,
      isFeatured: json['is_featured'] as bool? ?? false,
      isActive: json['is_active'] as bool? ?? true,
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'] as String)
          : null,
      updatedAt: json['updated_at'] != null
          ? DateTime.parse(json['updated_at'] as String)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'name_ar': nameAr,
      'name_en': nameEn,
      'slug': slug,
      'description': description,
      'logo_url': logoUrl,
      'is_featured': isFeatured,
      'is_active': isActive,
    };
  }

  factory BrandModel.fromEntity(BrandEntity entity) {
    return BrandModel(
      id: entity.id,
      name: entity.name,
      nameAr: entity.nameAr,
      nameEn: entity.nameEn,
      slug: entity.slug,
      description: entity.description,
      logoUrl: entity.logoUrl,
      isFeatured: entity.isFeatured,
      isActive: entity.isActive,
      createdAt: entity.createdAt,
      updatedAt: entity.updatedAt,
    );
  }
}
