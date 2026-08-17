import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:maezum/modules/Carts/cheefCart/cheef_cart_screen.dart';
import 'package:maezum/modules/bloc/cheef_cart_cubit.dart';
import 'package:maezum/modules/bloc/cheef_cubit.dart';
import 'package:maezum/modules/bloc/cheef_state.dart';
import 'package:maezum/modules/bloc/cubit.dart';
import 'package:maezum/modules/cheefs/widgets/chef_product_screen.dart';
import 'package:maezum/modules/cheefs/widgets/out_order_screen.dart';
import 'package:maezum/shared/components/constant.dart';
import 'package:maezum/shared/util/size_config.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:toastification/toastification.dart';

import '../../models/cheefCartModel.dart';

class CheefsScreen extends StatelessWidget {
  const CheefsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<cheefCubit, CheefState>(
      builder: (context, state) {
        var cheefs = AppCubit.get(context).vendors;
        final outOrders = cheefCubit.get(context).cheefOutOrder;
        return Scaffold(
          appBar: AppBar(
            actions: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                child: Stack(
                  children: [
                    CircleAvatar(
                      child: IconButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => BlocProvider.value(
                                value: CheefCartCubit.get(context),
                                child: CheefCartScreen(),
                              ),
                            ),
                          );
                        },
                        icon: Icon(
                          PhosphorIcons.shoppingCart(PhosphorIconsStyle.bold),
                          color: primaryColor,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
            elevation: 0,
            shadowColor: Colors.white,
            title: Text(
              'الشيفات و المطابخ',
              style: TextStyle(color: primaryColor),
            ),
            leading: Icon(
              PhosphorIcons.chefHat(PhosphorIconsStyle.bold),
              color: primaryColor,
            ),
          ),
          body: SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
              child: Column(
                children: [
                  SizedBox(
                    height: SizeConfig.defaultSize! * .5,
                    // child: CustomeCategoryList(
                    //
                    // ),
                  ),
                  Expanded(
                    child: GridView.builder(
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 12,
                        mainAxisSpacing: 12,
                        childAspectRatio: 1,
                      ),
                      itemBuilder: (context, index) => Stack(
                        children: [
                          Container(
                            clipBehavior: Clip.antiAliasWithSaveLayer,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(25),
                            ),
                            height: double.maxFinite,
                            width: double.maxFinite,
                            child: CachedNetworkImage(
                              imageUrl: cheefs[index]['logo'],
                              fit: BoxFit.fill,
                            ),
                          ),
                          Align(
                            alignment: Alignment.bottomRight,
                            child: Container(
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(25),
                              ),
                              child: IconButton(
                                onPressed: () =>
                                    cheefs[index]['IsOnline'] == '1'
                                    ? Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (_) => BlocProvider(
                                            create: (context) => cheefCubit()
                                              ..CallCheefCategories(
                                                cheefs[index]['id'],
                                              ),
                                            // Cubit جديد لكل شيف
                                            child: ChefProductScreen(
                                              cheefs[index],
                                            ),
                                          ),
                                        ),
                                      )
                                    : Toastification().show(
                                        title: Text('الشيف غير متاح الاُن'),
                                        icon: Icon(
                                          Icons.close_outlined,
                                          color: Colors.red,
                                        ),
                                      ),
                                icon: Icon(
                                  PhosphorIcons.basket(PhosphorIconsStyle.bold),
                                ),
                              ),
                            ),
                          ),
                          Align(
                            alignment: Alignment.bottomLeft,
                            child: Container(
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(25),
                              ),
                              child: IconButton(
                                onPressed: () {
                                  if (cheefs[index]['IsOnline'] != '1') {
                                    Toastification().show(
                                      title: Text('الشيف غير متاح الاُن'),
                                      icon: Icon(
                                        Icons.close_outlined,
                                        color: Colors.red,
                                      ),
                                    );
                                    return;
                                  }

                                  final chefId = cheefs[index]['id'];
                                  // 🔥 استدعاء الميثود
                                  cheefCubit
                                      .get(context)
                                      .getCheefOutOrder(chefId);

                                  // ⏩ الانتقال
                                  navigateTo(
                                    context,
                                    OutOrderScreen(cheefs[index]),
                                  );
                                },
                                // onPressed:
                                //     () =>
                                // cheefs[index]['IsOnline'] == '1' ? navigateTo(
                                //   context,
                                //   OutOrderScreen(cheefs[index]),
                                // ) : Toastification().show(
                                //     title: Text('الشيف غير متاح الاُن'),
                                //     icon: Icon(
                                //       Icons.close_outlined, color: Colors.red,)),
                                icon: Icon(
                                  PhosphorIcons.whatsappLogo(
                                    PhosphorIconsStyle.bold,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          Align(
                            alignment: Alignment.topLeft,
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: ClipOval(
                                child: Container(
                                  height: 15,
                                  width: 15,
                                  decoration: BoxDecoration(
                                    color: cheefs[index]['IsOnline'] == '1'
                                        ? Colors.lightGreen
                                        : Colors.red,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      itemCount: cheefs.length,
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
      listener: (context, state) {},
    );
  }
}
