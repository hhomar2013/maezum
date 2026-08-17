import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:maezum/modules/bloc/cubit.dart';
import 'package:maezum/modules/bloc/states.dart';
import 'package:maezum/modules/widgets/SctionTitle.dart';
import 'package:maezum/shared/components/constant.dart';
import 'package:maezum/shared/util/size_config.dart';

import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';

class StoresScreen extends StatelessWidget {
  const StoresScreen({super.key});
  @override
  Widget build(BuildContext context) {
    var cubit = AppCubit.get(context);
    return BlocConsumer<AppCubit, AppStates>(
      builder: (context, state) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SectionTitleScreen(title: "العروض"),
            SizedBox(
              width: double.infinity,
              height: SizeConfig.defaultSize! * 2,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: cubit.storesList.length,
                itemBuilder: (context, index) {
                  // bool isSelected = cubit.selectedIndex == index;
                  return GestureDetector(
                    onTap: () {
                      showBarModalBottomSheet(
                        context: context,
                        builder: (context) => Padding(
                          padding: const EdgeInsets.all(defualtPadding * 5),
                          child: SizedBox(
                            child: SafeArea(
                              child: SingleChildScrollView(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  children: [
                                    CachedNetworkImage(
                                      fit: BoxFit.fill,
                                      width: double.infinity,
                                      height: SizeConfig.defaultSize! * 2.5,
                                      imageUrl: cubit.storesList[index]['logo'],
                                      placeholder: (context, url) => Center(
                                        child: CircularProgressIndicator(
                                          color: primaryColor,
                                        ),
                                      ),
                                    ),
                                    Divider(),
                                    Text(
                                      '${cubit.storesList[index]['nameAr']}',
                                      style: TextStyle(
                                        fontSize: 25,
                                        color: primaryColor,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    SizedBox(height: 0.1),
                                    Html(
                                      data:
                                          '${cubit.storesList[index]['descriptionAr']}',
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                      );

                      // cubit.changeListItem(index);
                      // cubit.getCategories(cubit.Categories_list[index]);
                    },
                    child: Card(
                      elevation: 3,
                      clipBehavior: Clip.antiAlias,
                      margin: EdgeInsets.all(8),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: CachedNetworkImage(
                        imageUrl: cubit.storesList[index]['logo'],
                        fit: BoxFit.fill,
                        placeholder: (context, url) =>
                            Center(child: CircularProgressIndicator()),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        );
      },
      listener: (context, state) {},
    );
  }
}



// Container(
// width: SizeConfig.defaultSize!*3,
// height: SizeConfig.defaultSize!*3,
// decoration: BoxDecoration(
// color: Colors.grey.withOpacity(0.2),
// borderRadius: BorderRadius.circular(10)
// ),
// child:  CachedNetworkImage(
// width: SizeConfig.defaultSize!*2,
// fit: BoxFit.cover,
// imageUrl: cubit.storesList[index]['logo'],
// ),
// )