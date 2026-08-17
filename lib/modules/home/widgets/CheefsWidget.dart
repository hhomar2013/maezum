import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:maezum/models/HomeTitleModel.dart';
import 'package:maezum/modules/bloc/cubit.dart';
import 'package:maezum/modules/bloc/states.dart';
import 'package:maezum/modules/bottomBarScreens/cheefs_screen.dart';
import 'package:maezum/modules/widgets/SctionTitle.dart';
import 'package:maezum/modules/widgets/toast.dart';
import 'package:maezum/shared/components/constant.dart';
import 'package:maezum/shared/util/size_config.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';
import 'package:maezum/shared/components/constant.dart';
import 'package:toastification/toastification.dart';

class CheefWidget extends StatelessWidget {
  final List<dynamic> vendors;
  final List<HomeTitleModel> title;
  const CheefWidget(this.vendors, this.title, {super.key});

  @override
  Widget build(BuildContext context) {
    var cubit = AppCubit.get(context);
    final itemCount = cubit.vendors.length;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionTitleScreen(title: title.first.nameAr),
        SizedBox(
          width: double.maxFinite,
          height: SizeConfig.defaultSize! * 1,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: itemCount + 1, // نضيف عنصر لـ "عرض المزيد"
            itemBuilder: (context, index) {
              if (index < itemCount) {
                final vendor = vendors[index];
                final logoUrl = vendor['logo'] ?? '';
                final safeUrl = Uri.encodeFull(logoUrl);
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  child: GestureDetector(
                    child: ClipOval(
                      clipBehavior: Clip.antiAlias,
                      child: CachedNetworkImage(
                        imageUrl: safeUrl,
                        fit: BoxFit.fill,
                        width: SizeConfig.defaultSize,
                        placeholder: (context, url) =>
                            const Center(child: CircularProgressIndicator()),
                        errorWidget: (context, url, error) => const Icon(
                          Icons.broken_image,
                          size: 40,
                          color: Colors.grey,
                        ),
                      ),
                    ),
                  ),
                );
              } else {
                return Padding(
                  padding: const EdgeInsets.all(2),
                  child: CircleAvatar(
                    backgroundColor: Colors.amber,
                    radius: 50,
                    child: TextButton(
                      onPressed: () {
                        var cubit = AppCubit.get(context);
                        cubit.changeBottomNavBar(1);
                      },
                      child: const Text(
                        'المزيد',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      // style: TextButton.styleFrom(
                      //   backgroundColor: primaryColor,
                      // ),
                    ),
                  ),
                );
              }
            },
          ),
        ),
      ],
    );
  }
}
