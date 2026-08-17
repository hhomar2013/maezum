// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:maezum/models/HomeTitleModel.dart';
// import 'package:maezum/modules/bloc/tips_cubit.dart';
// import 'package:maezum/modules/widgets/SctionTitle.dart';
// import 'package:status_view/status_view.dart';
// import 'package:story_view/story_view.dart';
// import 'storyWidget.dart';
//
//
// class TipsScreen extends StatelessWidget {
//   final List<HomeTitleModel> title;
//   final List<dynamic> tips;
//
//   const TipsScreen(this.title, this.tips, {super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     final StoryController controller = StoryController();
//
//     return BlocProvider(
//       create: (_) => TipsCubit(),
//       child: BlocBuilder<TipsCubit, TipsState>(
//         builder: (context, state) {
//           final cubit = TipsCubit.get(context);
//           final sortedTips = cubit.sortTips(tips);
//
//           return Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               SectionTitleScreen(title: title.first.nameAr),
//               const SizedBox(height: 10),
//
//               SizedBox(
//                 height: 150,
//                 child: ListView.builder(
//                   scrollDirection: Axis.horizontal,
//                   itemCount: sortedTips.length,
//                   itemBuilder: (context, index) {
//                     final tip = sortedTips[index];
//                     final seen = cubit.isTipSeen(tip['id']);
//
//                     return Padding(
//                       padding: const EdgeInsets.all(8.0),
//                       child: Column(
//                         children: [
//                           GestureDetector(
//                             onTap: () {
//                               cubit.markTipAsSeen(tip['id']);
//
//                               Navigator.push(
//                                 context,
//                                 MaterialPageRoute(
//                                   builder: (_) => StoryViewerScreen(
//                                     controller: controller,
//                                     supTip: tip['sub_tips'],
//                                   ),
//                                 ),
//                               );
//                             },
//                             child: StatusView(
//                               radius: 40,
//                               spacing: 15,
//                               strokeWidth: 2,
//                               indexOfSeenStatus:
//                               seen ? tip['subTips_count'] : 0,
//                               numberOfStatus: tip['subTips_count'],
//                               padding: 4,
//                               centerImageUrl: tip['image'] ?? "",
//                               seenColor: Colors.grey,
//                               unSeenColor: Colors.red,
//                             ),
//                           ),
//                           const SizedBox(height: 10),
//                           Text(
//                             tip['title'],
//                             maxLines: 1,
//                             overflow: TextOverflow.ellipsis,
//                           ),
//                         ],
//                       ),
//                     );
//                   },
//                 ),
//               ),
//             ],
//           );
//         },
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:maezum/models/HomeTitleModel.dart';
import 'package:maezum/modules/bloc/tips_cubit.dart';
import 'package:maezum/modules/widgets/SctionTitle.dart';
import 'package:status_view/status_view.dart';
import 'package:story_view/story_view.dart';

import 'storyWidget.dart';

class TipsScreen extends StatelessWidget {
  final List<HomeTitleModel> title;
  final List<dynamic> tips;

  const TipsScreen(this.title, this.tips, {super.key});

  @override
  Widget build(BuildContext context) {
    final StoryController controller = StoryController();

    return BlocProvider(
      create: (_) => TipsCubit(),
      child: BlocBuilder<TipsCubit, TipsState>(
        builder: (context, state) {
          final cubit = TipsCubit.get(context);
          final sortedTips = cubit.sortTips(tips);

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SectionTitleScreen(title: title.first.nameAr),
              const SizedBox(height: 10),

              SizedBox(
                height: 150,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: sortedTips.length,
                  itemBuilder: (context, index) {
                    final tip = sortedTips[index];
                    final seen = cubit.isTipSeen(tip['id']);

                    return Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Column(
                        children: [
                          GestureDetector(
                            onTap: () {
                              cubit.markTipAsSeen(tip['id']);

                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => StoryViewerScreen(
                                    controller: controller,
                                    supTip: tip['sub_tips'],
                                  ),
                                ),
                              );
                            },
                            child: StatusView(
                              radius: 40,
                              spacing: 15,
                              strokeWidth: 2,
                              indexOfSeenStatus: seen
                                  ? tip['subTips_count']
                                  : 0,
                              numberOfStatus: tip['subTips_count'],
                              padding: 4,
                              centerImageUrl: tip['image'] ?? "",
                              seenColor: Colors.grey,
                              unSeenColor: Colors.red,
                            ),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            tip['title'],
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
