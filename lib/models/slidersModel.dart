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

  factory SlidersModel.fromJson(Map<String, dynamic> json) {
    return SlidersModel(
      id: json['id'],
      image: json['image'],
      url: json['url'],
      status: json['status'].toString(),
    );
  }
}