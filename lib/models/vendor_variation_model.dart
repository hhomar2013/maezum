class VendorVariationModel {
  final int id;
  final int itemId;
  final String name;
  final String price;
  final String createdAt;
  final String updatedAt;

  VendorVariationModel({
    required this.id,
    required this.itemId,
    required this.name,
    required this.price,
    required this.createdAt,
    required this.updatedAt,
  });

  factory VendorVariationModel.fromJson(Map<String, dynamic> json) {
    return VendorVariationModel(
      id: json['id'],
      itemId: json['item_id'],
      name: json['name'],
      price: json['price'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
    );
  }
}
