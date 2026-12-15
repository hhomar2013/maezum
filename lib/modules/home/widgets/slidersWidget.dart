import 'package:cached_network_image/cached_network_image.dart';
import 'package:card_swiper/card_swiper.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:maezum/models/slidersModel.dart';
import 'package:maezum/modules/bloc/cubit.dart';
import 'package:maezum/modules/bloc/states.dart';
import 'package:maezum/shared/components/constant.dart';
import 'package:maezum/shared/util/size_config.dart';

class SlidersWidget extends StatelessWidget {
  final List<SlidersModel> sliders;
  const SlidersWidget(this.sliders, {super.key});

  @override
  Widget build(BuildContext context) {
    final Size size = MediaQuery.of(context).size;
    print('hey');
    return Container(
      height: size.height > 700 ? 400 : 100,
      decoration: BoxDecoration(
        // color: Colors.green,
        borderRadius: BorderRadius.all(Radius.circular(10.0)),
      ),
      child: Swiper(
        itemBuilder: (context, index) {
          return CachedNetworkImage(
            imageUrl: sliders[index].image,
            fit: BoxFit.fill,
            placeholder: (context, url) =>
                Center(child: CircularProgressIndicator()),
          );
        },
        itemCount: sliders.length,
        viewportFraction: 1,
        scale: 1,
        autoplay: true,
        autoplayDelay: 10000,

        // control: SwiperControl(
        //   color: primaryColor,
        // ),
        pagination: SwiperPagination(
          builder: DotSwiperPaginationBuilder(
            activeColor: primaryColor,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}
