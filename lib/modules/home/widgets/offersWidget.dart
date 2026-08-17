import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:maezum/modules/bloc/cubit.dart';
import 'package:maezum/modules/bloc/states.dart';
import 'package:maezum/modules/widgets/SctionTitle.dart';
import 'package:maezum/shared/components/constant.dart';
import 'package:maezum/shared/util/size_config.dart';

class OffersWidget extends StatelessWidget {
  const OffersWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AppCubit, AppStates>(
      builder: (context, state) {
        var cubit = AppCubit.get(context);
        final Size size = MediaQuery.of(context).size;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SectionTitleScreen(title: "العروض"),
            SizedBox(
              height: SizeConfig.defaultSize! * 1.2,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemBuilder: (context, index) {
                  return Card(
                    elevation: 4,
                    clipBehavior: Clip.antiAlias,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(defualtCircular),
                    ),
                    child: CachedNetworkImage(
                      imageUrl: "${cubit.offers[index]['image']}",
                      fit: BoxFit.fill,
                      width: SizeConfig.screenWidth! * 0.3,
                      placeholder: (context, url) =>
                          Center(child: CircularProgressIndicator()),
                    ),
                  );
                },
                separatorBuilder: (context, index) =>
                    SizedBox(width: SizeConfig.defaultSize! * 0.1),
                itemCount: cubit.offers.length,
              ),
            ),
          ],
        );
      },
      listener: (context, state) {},
    );
  }
}
