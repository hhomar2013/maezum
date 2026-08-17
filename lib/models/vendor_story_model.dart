class VendorStory {
  final int? vendorId;
  final String? vendorName;
  final String? vendorLogo;
  final List<StoryItemModel>? stories;

  VendorStory({this.vendorId, this.vendorName, this.vendorLogo, this.stories});

  factory VendorStory.fromJson(Map<String, dynamic> json) {
    return VendorStory(
      vendorId: json['vendor_id'],
      vendorName: json['vendor_name'],
      vendorLogo: json['vendor_logo'],
      stories: json['stories'] != null
          ? (json['stories'] as List)
                .map((i) => StoryItemModel.fromJson(i))
                .toList()
          : [],
    );
  }
}

class StoryItemModel {
  final int? id;
  final String? type;
  final String? content;
  final String? backgroundColor; // لفك الـ Object الداخلي
  final String? fontColor;
  final bool? isVideo;
  final String? createdAtHuman;

  StoryItemModel({
    this.id,
    this.type,
    this.content,
    this.backgroundColor,
    this.fontColor,
    this.isVideo,
    this.createdAtHuman,
  });

  factory StoryItemModel.fromJson(Map<String, dynamic> json) {
    return StoryItemModel(
      id: json['id'],
      type: json['type'],
      content: json['content'],
      // فك الـ Map بتاعة bg_color
      backgroundColor: json['bg_color'] != null
          ? json['bg_color']['backgroud']
          : '#000000',
      fontColor: json['bg_color'] != null
          ? json['bg_color']['font_color']
          : '#ffffff',
      isVideo: json['is_video'],
      createdAtHuman: json['created_at_human'] ?? 'منذ قليل',
    );
  }
}
