import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:maezum/modules/bloc/cubit.dart';
import 'package:maezum/shared/components/constant.dart';
import 'package:maezum/shared/util/size_config.dart';
import 'package:salomon_bottom_bar/salomon_bottom_bar.dart'
    show SalomonBottomBar, SalomonBottomBarItem;
import 'package:phosphor_flutter/phosphor_flutter.dart';

import '../../bloc/states.dart';

class myAppScreen extends StatelessWidget {
  const myAppScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: BlocConsumer<AppCubit, AppStates>(
        builder: (context, state) {
          AppCubit cubit = AppCubit.get(context);
          if (state is AppLoadingState) {
            return const Scaffold(
              body: Center(child: CircularProgressIndicator()),
            );
          }
          return Scaffold(
            body: IndexedStack(
              index: cubit.currentIndex,
              children: cubit.screens,
            ),
            bottomNavigationBar: ClipRRect(
              clipBehavior: Clip.antiAliasWithSaveLayer,
              borderRadius: BorderRadius.only(
                topRight: Radius.circular(25),
                topLeft: Radius.circular(25),
              ),
              child: SizedBox(
                height: SizeConfig.defaultSize! * 1,
                child: BottomNavigationBar(
                  type: BottomNavigationBarType.fixed,
                  unselectedItemColor: Colors.black38,
                  iconSize: 25,
                  currentIndex: cubit.currentIndex,
                  onTap: (index) {
                    cubit.changeBottomNavBar(index);
                  },
                  selectedItemColor: primaryColor,
                  items: [
                    BottomNavigationBarItem(
                      icon: Icon(PhosphorIcons.house(PhosphorIconsStyle.bold)),
                      label: 'الرئيسية',
                    ),
                    BottomNavigationBarItem(
                      icon: Icon(
                        PhosphorIcons.chefHat(PhosphorIconsStyle.bold),
                      ),
                      label: 'الشيفات',
                    ),
                    BottomNavigationBarItem(
                      icon: Icon(
                        PhosphorIcons.shoppingCartSimple(
                          PhosphorIconsStyle.bold,
                        ),
                      ),
                      label: 'ميني ماركت',
                    ),
                    BottomNavigationBarItem(
                      icon: Icon(PhosphorIcons.user(PhosphorIconsStyle.bold)),
                      label: 'حسابي',
                    ),
                    BottomNavigationBarItem(
                      icon: Icon(PhosphorIcons.dotsThreeOutline()),
                      label: 'المزيد',
                    ),
                  ],
                ),
              ),
            ),
          );
        },
        listener: (context, state) {},
      ),
    );
  }
}
