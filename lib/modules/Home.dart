import 'package:cached_network_image/cached_network_image.dart';
import 'package:fade_shimmer/fade_shimmer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:maezum/modules/bloc/cubit.dart';
import 'package:maezum/modules/bloc/HomeCubit.dart';
import 'package:maezum/modules/bloc/HomeStates.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<HomeCubit, HomeStates>(
      builder: (context, state) {
        final cubit = HomeCubit.get(context);
        final sliders = cubit.slidersList;
        final tipTitle = cubit.tipTile;
        final mainTip = cubit.mainTip;
        final storeTitle = cubit.storeTitle;
        final stores = cubit.stores;
        final vendorTitle = cubit.vendorsTitle;
        final vendors = cubit.vendors;
        final faqTitle = cubit.faqTitle;
        final faq = cubit.faq;
        final paymentMethodsTitle = cubit.paymentMethodsTitle;
        final paymentMethods = cubit.paymentMethods;
        if (state is HomeAppLoadingState) {
          // return Scaffold(body: Center(child: CircularProgressIndicator()));
          ///
          return Scaffold(
            body: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                FadeShimmer(
                  height: 8,
                  width: 150,
                  radius: 4,
                  millisecondsDelay: 0,
                  fadeTheme: FadeTheme.light,
                ),
                SizedBox(height: 8),
                FadeShimmer(
                  height: 8,
                  width: 170,
                  radius: 4,
                  millisecondsDelay: 300, // 300ms delay
                  fadeTheme: FadeTheme.light,
                ),
                SizedBox(height: 8),
                FadeShimmer(
                  height: 8,
                  width: 120,
                  radius: 4,
                  millisecondsDelay: 600, // 600ms delay
                  fadeTheme: FadeTheme.light,
                ),
              ],
            ),
          );
        }
        if (state is HomeAppErrorState) {
          print("${state.error}");
          return Scaffold(
            body: Center(child: Text("${state.error.toString()}")),
          );
        }
        return Scaffold(
          appBar: AppBar(),
          body: SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("${vendorTitle.first.nameAr}"),
                Expanded(
                  flex: 1,
                  child: ListView.separated(
                    itemBuilder: (context, index) {
                      return ListTile(
                        title: CircleAvatar(
                          radius: 60,
                          backgroundImage: CachedNetworkImageProvider(
                            vendors[index]['logo'],
                          ),
                        ),
                        subtitle: Text("${vendors[index]['nameAr']}"),
                      );
                    },
                    separatorBuilder: (context, index) =>
                        const SizedBox(height: 10),
                    itemCount: vendors.length,
                  ),
                ),
                SizedBox(height: 10),
                Text("${faqTitle.first.nameAr}"),
                Expanded(
                  flex: 1,
                  child: ListView.separated(
                    itemBuilder: (context, index) {
                      return ListTile(
                        title: Text("${faq[index]['question']}"),
                        subtitle: Text("${faq[index]['answer']}"),
                      );
                    },
                    separatorBuilder: (context, index) =>
                        const SizedBox(height: 10),
                    itemCount: faq.length,
                  ),
                ),
                // Payment Methods
                Text("${paymentMethodsTitle.first.nameAr}"),
                Expanded(
                  flex: 1,
                  child: ListView.separated(
                    itemBuilder: (context, index) {
                      return ListTile(
                        title: Text("${paymentMethods[index].name}"),
                        subtitle: Text("${paymentMethods[index].code}"),
                      );
                    },
                    separatorBuilder: (context, index) =>
                        const SizedBox(height: 10),
                    itemCount: faq.length,
                  ),
                ),
              ],
            ),
          ),
        );
      },
      listener: (context, state) {},
    );
  }
}
