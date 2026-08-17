class MarketCategoriesModal {
  final int? id;
  final String? nameAr;
  final String? nameEn;
  final String? image;

  MarketCategoriesModal({
    this.id,
    this.nameAr,
    this.nameEn,
    this.image,
  });

  // تحويل من JSON إلى Model
  factory MarketCategoriesModal.fromJson(Map<String, dynamic> json) {
    return MarketCategoriesModal(
      id: json['id'],
      nameAr: json['nameAr'],
      nameEn: json['nameEn'],
      image: json['image'],
    );
  }

  // تحويل من Model إلى JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'nameAr': nameAr,
      'nameEn': nameEn,
      'image': image,
    };
  }
}