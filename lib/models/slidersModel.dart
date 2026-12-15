
class SlidersModel {
  final int id;
  final String image;
  final String? url;
  final String status;

  SlidersModel({
    required this.id,
    required this.image,
    this.url,
    required this.status,
  });

  bool get isActive => status == '1';

  factory SlidersModel.fromJson(Map<String, dynamic> json) {
    return SlidersModel(
      id: int.tryParse(json['id'].toString()) ?? 0,
      image: json['image']?.toString() ?? '',
      url: json['url']?.toString(),
      status: json['status']?.toString() ?? '0',
    );
  }
}
 