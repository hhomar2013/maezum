import 'package:flutter/material.dart';
import 'package:maezum/models/vendor_story_model.dart';
import 'package:maezum/modules/vendors_status/status_details_screen.dart';

class StoryWrapperScreen extends StatefulWidget {
  final List<VendorStory> allVendors;
  final int initialIndex;

  const StoryWrapperScreen({
    super.key,
    required this.allVendors,
    required this.initialIndex,
  });

  @override
  State<StoryWrapperScreen> createState() => _StoryWrapperScreenState();
}

class _StoryWrapperScreenState extends State<StoryWrapperScreen> {
  late PageController _pageController;

  @override
  void initState() {
    super.initState();
    // بنخلي الـ PageView يبدأ من الشيف اللي اليوزر ضغط عليه
    _pageController = PageController(initialPage: widget.initialIndex);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: PageView.builder(
        controller: _pageController,
        itemCount: widget.allVendors.length,
        itemBuilder: (context, index) {
          return StatusDetailsScreen(
            vendor: widget.allVendors[index],
            // دي الميزة اللي إنت عاوزها: لما يخلص حالات الشيف ده
            onAllStoriesFinished: () {
              if (index < widget.allVendors.length - 1) {
                // لو فيه شيف بعده، اقلب الصفحة أوتوماتيك
                _pageController.nextPage(
                  duration: const Duration(milliseconds: 600),
                  curve: Curves.easeInOut,
                );
              } else {
                // لو ده آخر شيف، اقفل صفحة الحالات خالص
                Navigator.pop(context);
              }
            },
          );
        },
      ),
    );
  }
}
