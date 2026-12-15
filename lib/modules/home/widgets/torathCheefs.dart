import 'package:flutter/material.dart';
import 'package:maezum/modules/widgets/SctionTitle.dart';
import 'package:maezum/shared/util/size_config.dart';

class TorathCheefs extends StatelessWidget {
  const TorathCheefs({super.key});

  // 1. فصل البيانات كـ String ثوابت خارج دالة build لتوفير الذاكرة
  static const List<String> _imagePaths = [
    'asset/images/chef/2.jpg',
    'asset/images/chef/3.jpg',
    'asset/images/chef/4.jpg',
    'asset/images/chef/5.jpg',
  ];

  @override
  Widget build(BuildContext context) {
    // 2. استخدام قيمة افتراضية آمنة لتجنب Null Check Error
    final double defaultSize = SizeConfig.defaultSize ?? 10.0;
    final double cardHeight = defaultSize * 2;
    final double cardWidth = defaultSize * 3.5;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionTitleScreen(title: "تراث الشيف"),
        const SizedBox(height: 8),
        SizedBox(
          height: cardHeight,
          // 3. استخدام separated لإعطاء مسافات نظيفة بين الكروت
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            itemCount: _imagePaths.length,
            separatorBuilder: (_, __) => const SizedBox(width: 10),
            itemBuilder: (context, index) {
              return _ChefHeritageCard(
                imagePath: _imagePaths[index],
                width: cardWidth,
              );
            },
          ),
        ),
      ],
    );
  }
}

class _ChefHeritageCard extends StatelessWidget {
  final String imagePath;
  final double width;

  const _ChefHeritageCard({
    required this.imagePath,
    required this.width,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.zero, // لإزالة الهوامش الافتراضية للكارت والاعتماد على separatorBuilder
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      elevation: 4,
      child: Image.asset(
        imagePath,
        width: width,
        height: double.infinity,
        fit: BoxFit.cover, // للحفاظ على أبعاد الصورة دون مطّ
        cacheWidth: (width * 2).toInt(), // تحسين استهلاك الذاكرة (RAM)
        errorBuilder: (context, error, stackTrace) => Container(
          width: width,
          color: Colors.grey.shade200,
          child: const Icon(Icons.broken_image, color: Colors.grey),
        ),
      ),
    );
  }
}