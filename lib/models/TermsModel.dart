class TermModel {
  final int id;
  final String title;
  final String content;

  TermModel({
    required this.id,
    required this.title,
    required this.content,
  });

  factory TermModel.fromJson(Map<String, dynamic> json) {
    return TermModel(
      id: json['id'],
      title: json['title'],
      content: json['content'],
    );
  }
}
