// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:hexcolor/hexcolor.dart';
// import 'package:maezum/modules/bloc/cubit.dart';
// import 'package:maezum/modules/bloc/states.dart';
// import 'package:story_view/controller/story_controller.dart';
// import 'package:story_view/widgets/story_view.dart';
//
// class StoryViewerScreen extends StatelessWidget {
//   final StoryController controller;
//   final List<dynamic> supTip;
//
//   const StoryViewerScreen({required this.controller, required this.supTip});
//
//   @override
//   Widget build(BuildContext context) {
//     return BlocConsumer<AppCubit, AppStates>(
//       builder: (context, state) {
//         List<StoryItem> stories =
//             supTip.map<StoryItem>((sub) {
//               if (sub['type'] == 'text') {
//                 return StoryItem.text(
//                   title: sub['content'],
//                   backgroundColor: HexColor(sub['hex_color']['background']),
//                 );
//               } else if (sub['type'] == 'file') {
//                 return StoryItem.inlineImage(
//                   url:
//                       sub['content'] ??
//                       "https://image.ibb.co/cU4WGx/Omotuo-Groundnut-Soup-braperucci-com-1.jpg",
//                   imageFit: BoxFit.fitWidth,
//                   controller: controller,
//
//                 );
//               } else {
//                 return StoryItem.text(
//                   title: 'نوع غير مدعوم',
//                   backgroundColor: Colors.grey,
//                 );
//               }
//             }).toList();
//
//         return Scaffold(
//           body: Stack(
//             children: [
//               StoryView(
//                 storyItems: stories,
//                 controller: controller,
//                 onComplete: () => Navigator.pop(context),
//                 repeat: false,
//               ),
//               Positioned(
//                 top: 65,
//                 left: 10,
//                 child: IconButton(
//                   icon: const Icon(Icons.arrow_back, color: Colors.white),
//                   onPressed: () {
//                     Navigator.pop(context);
//                   },
//                 ),
//               ),
//             ],
//           ),
//         );
//       },
//       listener: (context, state) {},
//     );
//   }
// }

// import 'dart:async';
//
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:hexcolor/hexcolor.dart';
// import 'package:maezum/modules/bloc/cubit.dart';
// import 'package:maezum/modules/bloc/states.dart';
// import 'package:story_view/controller/story_controller.dart';
// import 'package:story_view/widgets/story_view.dart';
//
// class StoryViewerScreen extends StatefulWidget {
//   final StoryController controller;
//   final List<dynamic> supTip;
//
//   const StoryViewerScreen({
//     super.key,
//     required this.controller,
//     required this.supTip,
//   });
//
//   @override
//   State<StoryViewerScreen> createState() => _StoryViewerScreenState();
// }
//
// class _StoryViewerScreenState extends State<StoryViewerScreen> {
//   bool lockSwipe = false;
//
//   // 🎬 extensions المدعومة
//   bool isVideo(String url) {
//     final uri = Uri.parse(url);
//     final ext = uri.path.toLowerCase();
//     return ext.endsWith('.mp4') ||
//         ext.endsWith('.webm') ||
//         ext.endsWith('.mov');
//   }
//
//   void lockFor(Duration duration) {
//     lockSwipe = true;
//     setState(() {});
//
//     Timer(duration, () {
//       lockSwipe = false;
//       setState(() {});
//     });
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return BlocConsumer<AppCubit, AppStates>(
//       listener: (context, state) {},
//       builder: (context, state) {
//         List<StoryItem> stories = widget.supTip.map<StoryItem>((sub) {
//           // 📝 Text
//           if (sub['type'] == 'text') {
//             return StoryItem.text(
//               title: sub['content'],
//               backgroundColor: HexColor(sub['hex_color']['background']),
//             );
//           }
//
//           // 📁 File (Image / Video)
//           else if (sub['type'] == 'file') {
//             final String url = sub['content'];
//
//             // 🎬 Video
//             if (isVideo(url)) {
//               const videoDuration = Duration(seconds: 2000);
//
//               return StoryItem.pageVideo(
//                 url,
//                 controller: widget.controller,
//                 duration: videoDuration,
//                 loadingWidget: const Center(
//                   child: CircularProgressIndicator(color: Colors.white),
//                 ),
//               );
//             }
//
//             // 🖼 Image
//             return StoryItem.inlineImage(
//               url: url,
//               controller: widget.controller,
//               imageFit: BoxFit.fitWidth,
//             );
//           }
//
//           // ❌ Unsupported
//           else {
//             return StoryItem.text(
//               title: 'نوع غير مدعوم',
//               backgroundColor: Colors.grey,
//             );
//           }
//         }).toList();
//
//         return Scaffold(
//           backgroundColor: Colors.black,
//           body: Stack(
//             children: [
//               // 🔒 منع السحب أثناء الفيديو
//               AbsorbPointer(
//                 absorbing: lockSwipe,
//                 child: StoryView(
//                   storyItems: stories,
//                   controller: widget.controller,
//                   onComplete: () => Navigator.pop(context),
//                   repeat: false,
//                 ),
//               ),
//
//               // ⬅️ Back button
//               Positioned(
//                 top: 65,
//                 left: 10,
//                 child: IconButton(
//                   icon: const Icon(Icons.arrow_back, color: Colors.white),
//                   onPressed: () => Navigator.pop(context),
//                 ),
//               ),
//             ],
//           ),
//         );
//       },
//     );
//   }
// }

import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:maezum/modules/bloc/cubit.dart';
import 'package:maezum/modules/bloc/states.dart';
import 'package:story_view/controller/story_controller.dart';
import 'package:story_view/utils.dart';
import 'package:story_view/widgets/story_view.dart';

class StoryViewerScreen extends StatefulWidget {
  final StoryController controller;
  final List<dynamic> supTip;

  const StoryViewerScreen({
    super.key,
    required this.controller,
    required this.supTip,
  });

  @override
  State<StoryViewerScreen> createState() => _StoryViewerScreenState();
}

class _StoryViewerScreenState extends State<StoryViewerScreen> {
  // قائمة الـ Stories يتم تعريفها هنا لتجنب إعادة البناء (Rebuild) المستمر
  late List<StoryItem> stories;

  @override
  void initState() {
    super.initState();
    _buildStoryItems();
  }

  // دالة لفحص هل الرابط فيديو أم لا
  bool isVideo(String url) {
    final String path = url.toLowerCase();
    return path.contains('.mp4') ||
        path.contains('.mov') ||
        path.contains('.webm') ||
        path.contains('.m4v');
  }

  // تحضير العناصر مرة واحدة عند فتح الشاشة
  void _buildStoryItems() {
    stories = widget.supTip.map<StoryItem>((sub) {
      final String type = sub['type'] ?? '';
      final String content = sub['content'] ?? '';

      // 1. حالة النص
      if (type == 'text') {
        return StoryItem.text(
          title: content,
          backgroundColor: sub['hex_color'] != null
              ? HexColor(sub['hex_color']['background'])
              : Colors.blueGrey,
        );
      }
      // 2. حالة الملف (صورة أو فيديو)
      else if (type == 'file') {
        if (isVideo(content)) {
          return StoryItem.pageVideo(
            content,
            controller: widget.controller,
            // يفضل ترك المدة للمكتبة لتحددها بناءً على طول الفيديو
            // أو وضع مدة احتياطية مثل 60 ثانية
            duration: const Duration(seconds: 60),
          );
        } else {
          return StoryItem.pageImage(
            url: content,
            controller: widget.controller,
            imageFit: BoxFit.contain,
          );
        }
      }

      // 3. حالة نوع غير مدعوم
      return StoryItem.text(
        title: 'نوع المحتوى غير مدعوم',
        backgroundColor: Colors.redAccent,
      );
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    // استخدمنا BlocBuilder فقط إذا كنت تحتاج لتغيير شيء في الواجهة بناءً على الـ Cubit
    return BlocBuilder<AppCubit, AppStates>(
      builder: (context, state) {
        return Scaffold(
          backgroundColor: Colors.black,
          body: Stack(
            children: [
              // عرض القصص
              StoryView(
                storyItems: stories,
                controller: widget.controller,
                onComplete: () {
                  Navigator.pop(context);
                },
                onVerticalSwipeComplete: (direction) {
                  if (direction == Direction.down) {
                    Navigator.pop(context);
                  }
                },
                repeat: false,
              ),

              // زر العودة (Close Button)
              Positioned(
                top: 50,
                left: 20,
                child: CircleAvatar(
                  backgroundColor: Colors.black54,
                  child: IconButton(
                    icon: const Icon(Icons.close, color: Colors.white),
                    onPressed: () => Navigator.pop(context),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
