class MarketModel {
  final int? id;
  final String? arName;
  final String? enName;
  final int? categoryId;
  final String? categoryAr;
  final String? categoryEn;
  final String? description;
  final String? price; // السعر الافتراضي
  final String? image;
  final List<VariationModel>? variations; // القائمة الجديدة

  MarketModel({
    this.id,
    this.arName,
    this.enName,
    this.categoryId,
    this.categoryAr,
    this.categoryEn,
    this.description,
    this.price,
    this.image,
    this.variations,
  });

  factory MarketModel.fromJson(Map<String, dynamic> json) {
    return MarketModel(
      id: json['id'],
      arName: json['arName'],
      enName: json['enName'],
      categoryId: json['category_id'],
      categoryAr: json['category_ar'],
      categoryEn: json['category_en'],
      description: json['description'],
      price: json['price'],
      image: json['image'],
      // مابينج لقائمة الأحجام
      variations: json['variations'] != null
          ? (json['variations'] as List)
          .map((v) => VariationModel.fromJson(v))
          .toList()
          : null,
    );
  }
}

// كلاس الأحجام الجديد
class VariationModel {
  final String? name;
  final String? price;

  VariationModel({this.name, this.price});

  factory VariationModel.fromJson(Map<String, dynamic> json) {
    return VariationModel(
      name: json['name'],
      price: json['price'],
    );
  }
}