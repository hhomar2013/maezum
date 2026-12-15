class HomeTitleModel {
  final String nameAr;
  final String nameEn;

  const HomeTitleModel({
    required this.nameAr,
    required this.nameEn,
  });

  factory HomeTitleModel.fromJson(Map<String, dynamic> json) {
    return HomeTitleModel(
      nameAr: json['name_ar']?.toString() ?? '',
      nameEn: json['name_en']?.toString() ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name_ar': nameAr,
      'name_en': nameEn,
    };
  }
}