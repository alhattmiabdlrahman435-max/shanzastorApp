class BrandCardModel {
  final String image;
  final String brandName;
  final void Function()? onTap;
  final double? height;
  final double? width;
  final bool showBorder;
  final bool isVerified;
  final int productCount;

  BrandCardModel({
    required this.productCount,
    required this.image,
    required this.brandName,
    this.onTap,
    this.height,
    this.width,
    this.showBorder = false,
    this.isVerified = false,
  });

  BrandCardModel copyWith({
    String? image,
    String? brandName,
    void Function()? onTap,
    double? height,
    double? width,
    bool? showBorder,
    bool? isVerified,
    int? productCount,
  }) {
    return BrandCardModel(
      image: image ?? this.image,
      brandName: brandName ?? this.brandName,
      onTap: onTap ?? this.onTap,
      height: height ?? this.height,
      width: width ?? this.width,
      showBorder: showBorder ?? this.showBorder,
      isVerified: isVerified ?? this.isVerified,
      productCount: productCount ?? this.productCount,
    );
  }
}
