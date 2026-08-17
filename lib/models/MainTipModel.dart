import 'hex_color.dart';
class MainTipModel {
  final int id;
  final int mainTipId;
  final String type;
  final String content;
  final HexColor hexColor;
  final DateTime createdAt;
  final DateTime updatedAt;

  MainTipModel({
    required this.id,
    required this.mainTipId,
    required this.type,
    required this.content,
    required this.hexColor,
    required this.createdAt,
    required this.updatedAt,
  });

  factory MainTipModel.fromJson(Map<String, dynamic> json) {
    return MainTipModel(
      id: json['id'],
      mainTipId: json['main_tip_id'],
      type: json['type'],
      content: json['content'],
      hexColor: HexColor.fromJson(json['hex_color']),
      createdAt: DateTime.parse(json['created_at']),
      updatedAt: DateTime.parse(json['updated_at']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'main_tip_id': mainTipId,
      'type': type,
      'content': content,
      'hex_color': hexColor.toJson(),
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }
}
