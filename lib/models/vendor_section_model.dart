class VendorSectionModel {
  final int id;
  final String nameAr;
  final String? image;


  VendorSectionModel({
    required this.id,
    required this.nameAr,
    this.image,
  });

  factory VendorSectionModel.fromJson(Map<String, dynamic> json) {
    return VendorSectionModel(
      id: json['id'],
      nameAr: json['nameAr'] ?? '',
      image: json['image'],
    );
  }
}
