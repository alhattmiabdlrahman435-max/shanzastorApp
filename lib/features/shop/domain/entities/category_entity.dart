import 'package:equatable/equatable.dart';

class CategoryEntity extends Equatable {
  final String id;
  final String name;
  final String? nameAr;
  final String? nameEn;
  final String? slug;
  final String? description;
  final String? imageUrl;
  final String? parentId;
  final int sortOrder;
  final bool isActive;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  const CategoryEntity({
    required this.id,
    required this.name,
    this.nameAr,
    this.nameEn,
    this.slug,
    this.description,
    this.imageUrl,
    this.parentId,
    this.sortOrder = 0,
    this.isActive = true,
    this.createdAt,
    this.updatedAt,
  });

  bool get isParent => parentId == null;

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
    imageUrl,
    parentId,
    sortOrder,
    isActive,
    createdAt,
    updatedAt,
  ];

  CategoryEntity copyWith({
    String? id,
    String? name,
    String? nameAr,
    String? nameEn,
    String? slug,
    String? description,
    String? imageUrl,
    String? parentId,
    int? sortOrder,
    bool? isActive,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return CategoryEntity(
      id: id ?? this.id,
      name: name ?? this.name,
      nameAr: nameAr ?? this.nameAr,
      nameEn: nameEn ?? this.nameEn,
      slug: slug ?? this.slug,
      description: description ?? this.description,
      imageUrl: imageUrl ?? this.imageUrl,
      parentId: parentId ?? this.parentId,
      sortOrder: sortOrder ?? this.sortOrder,
      isActive: isActive ?? this.isActive,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
