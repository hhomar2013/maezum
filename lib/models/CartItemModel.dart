class CartItemModel {
  final int productId;
  final String name;
  final String image;
  final double price;
  final String? variationName;
  int quantity;

  CartItemModel({
    required this.productId,
    required this.name,
    required this.image,
    required this.price,
    this.variationName,
    this.quantity = 1,
  });

  // --- الميثود اللي ناقصة عشان تحول من Map لـ Object ---
  factory CartItemModel.fromJson(Map<String, dynamic> json) {
    return CartItemModel(
      productId: json['product_id'],
      name: json['product_name'],
      image: json['image'] ?? "", // تأكد إنك بتخزن الصورة في الـ toJson برضه
      price: double.parse(json['unit_price'].toString()),
      variationName: json['variation_name'],
      quantity: json['quantity'],
    );
  }

  // وتأكد إن الـ toJson فيها الـ image والـ variation_name عشان الحفظ يكمل
  Map<String, dynamic> toJson() {
    return {
      "product_id": productId,
      "product_name": name,
      "image": image, // مهمة عشان لما يفتح السلة تاني يشوف الصورة
      "unit_price": price,
      "variation_name": variationName,
      "quantity": quantity,
      "sub_total": price * quantity,
    };
  }
}