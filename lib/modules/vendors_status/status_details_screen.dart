import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:maezum/models/vendor_story_model.dart';
import 'package:story_view/story_view.dart';

// ميثود مساعدة لتحويل الـ Hex لـ Color
Color hexToColor(String hexString) {
  final buffer = StringBuffer();
  if (hexString.length == 6 || hexString.length == 7) buffer.write('ff');
  buffer.write(hexString.replaceFirst('#', ''));
  return Color(int.parse(buffer.toString(), radix: 16));
}

class StatusDetailsScreen extends StatelessWidget {
  final VendorStory vendor;
  final VoidCallback onAllStoriesFinished; // الإضافة هنا
  final StoryController controller = StoryController();

  StatusDetailsScreen({
    super.key,
    required this.vendor,
    required this.onAllStoriesFinished, // الإضافة هنا
  });

  @override
  Widget build(BuildContext context) {
    List<StoryItem> storyItems = [];

    for (var story in vendor.stories!) {
      if (story.type == 'text') {
        storyItems.add(
          StoryItem.text(
            title: story.content ?? "",
            backgroundColor: hexToColor(story.backgroundColor ?? "#000000"),
            textStyle: TextStyle(
              color: hexToColor(story.fontColor ?? "#ffffff"),
              fontSize: 24,
            ),
          ),
        );
      } else if (story.type == 'video') {
        storyItems.add(
          StoryItem.pageVideo(story.content!, controller: controller),
        );
      } else if (story.type == 'image') {
        storyItems.add(
          StoryItem.pageImage(url: story.content!, controller: controller),
        );
      }
    }

    return Scaffold(
      body: Stack(
        children: [
          // 1. عرض الستوري
          StoryView(
            storyItems: storyItems,
            controller: controller,
            onComplete: onAllStoriesFinished,
            onVerticalSwipeComplete: (direction) {
              if (direction == Direction.down) Navigator.pop(context);
            },
          ),

          // 2. الهيدر (صورة الشيف واسمه)
          Positioned(
            top: 90, // مسافة من الأعلى عشان الـ Status Bar
            left: 15,
            right: 20,
            child: Row(
              children: [
                // زر الرجوع (اختياري)
                IconButton(
                  icon: const Icon(Icons.arrow_back, color: Colors.white),
                  onPressed: () => Navigator.pop(context),
                ),

                // صورة الشيف
                CircleAvatar(
                  radius: 20,
                  backgroundColor: Colors.grey[300],
                  backgroundImage: CachedNetworkImageProvider(
                    vendor.vendorLogo ?? '',
                  ),
                ),

                const SizedBox(width: 12),

                // اسم الشيف
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        vendor.vendorName ?? '',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          shadows: [Shadow(blurRadius: 2, color: Colors.black)],
                        ),
                      ),
                      // const Text(
                      //   "منذ قليل", // ممكن تمرر الوقت هنا من الـ API
                      //   style: TextStyle(
                      //     color: Colors.white70,
                      //     fontSize: 12,
                      //     shadows: [Shadow(blurRadius: 2, color: Colors.black)],
                      //   ),
                      // ),
                    ],
                  ),
                ),

                // زرار إغلاق (X)
                IconButton(
                  icon: const Icon(Icons.close, color: Colors.white),
                  onPressed: () => Navigator.pop(context),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
