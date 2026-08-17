class HexColor {
  final String background;
  final String fontColor;

  HexColor({
    required this.background,
    required this.fontColor,
  });

  factory HexColor.fromJson(Map<String, dynamic> json) {
    return HexColor(
      background: json['background'],
      fontColor: json['font_color'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'background': background,
      'font_color': fontColor,
    };
  }
}
