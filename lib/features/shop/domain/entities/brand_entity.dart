import 'package:equatable/equatable.dart';

class BrandEntity extends Equatable {
  final String id;
  final String name;
  final String? nameAr;
  final String? nameEn;
  final String? slug;
  final String? description;
  final String? logoUrl;
  final bool isFeatured;
  final bool isActive;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  const BrandEntity({
    required this.id,
    required this.name,
    this.nameAr,
    this.nameEn,
    this.slug,
    this.description,
    this.logoUrl,
    this.isFeatured = false,
    this.isActive = true,
    this.createdAt,
    this.updatedAt,
  });

  String localizedName(String localeCode) {
    if (localeCode.toLowerCase().startsWith('ar')) {
      return (nameAr != null && nameAr!.trim().isNotEmpty) ? nameAr! : name;
    }
    return (nameEn != null && nameEn!.trim().isNotEmpty) ? nameEn! : name;
  }

  @override
  List<Object?> get props => [
    id,
    name,
    nameAr,
    nameEn,
    slug,
    description,
    logoUrl,
    isFeatured,
    isActive,
    createdAt,
    updatedAt,
  ];

  BrandEntity copyWith({
    String? id,
    String? name,
    String? nameAr,
    String? nameEn,
    String? slug,
    String? description,
    String? logoUrl,
    bool? isFeatured,
    bool? isActive,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return BrandEntity(
      id: id ?? this.id,
      name: name ?? this.name,
      nameAr: nameAr ?? this.nameAr,
      nameEn: nameEn ?? this.nameEn,
      slug: slug ?? this.slug,
      description: description ?? this.description,
      logoUrl: logoUrl ?? this.logoUrl,
      isFeatured: isFeatured ?? this.isFeatured,
      isActive: isActive ?? this.isActive,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
