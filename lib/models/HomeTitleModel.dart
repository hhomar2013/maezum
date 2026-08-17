class HomeTitleModel {
  final String nameAr;
  final String nameEn;

  HomeTitleModel({required this.nameAr, required this.nameEn});

  factory HomeTitleModel.fromJson(Map<String, dynamic> json) {
    return HomeTitleModel(nameAr: json['name_ar'], nameEn: json['name_en']);
  }
}
