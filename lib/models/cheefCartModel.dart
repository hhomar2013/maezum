class CheefCartModel {
  final int id;
  final int customerId;
  final int itemId;
  final int itemVariationId;
  final int quantity;
  final double price;
  final double total;
  final String name;
  final String vName;
  final int vendorId;
  final String? image; // أصبحت Optional هنا

  CheefCartModel({
    required this.id,
    required this.itemId,
    required this.customerId,
    required this.itemVariationId,
    required this.quantity,
    required this.price,
    required this.total,
    required this.name,
    required this.vName,
    required this.vendorId,
    this.image, // شيلنا الـ required من هنا
  });

  factory CheefCartModel.fromJson(Map<String, dynamic> json) {
    return CheefCartModel(
      id: json['id'],
      customerId: json['customer_id'],
      itemId: int.parse(json['item_id'].toString()),
      itemVariationId: json['item_variation_id'],
      quantity: int.parse(json['quantity'].toString()),
      price: double.tryParse(json['price'].toString()) ?? 0.0,
      total: double.tryParse(json['total'].toString()) ?? 0.0,
      name: json['name'] ?? '',
      vName: json['v_name'] ?? '',
      vendorId: int.parse(json['vendor_id'].toString()),
      image: json['image'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'customer_id': customerId,
      'item_id': itemId,
      'item_variation_id': itemVariationId,
      'quantity': quantity,
      'price': price,
      'total': total,
      'name': name,
      'v_name': vName,
      'vendor_id': vendorId,
      'image': image, // هتتضاف في الـ Map عادي حتى لو null
    };
  }
}