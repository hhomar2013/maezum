import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:maezum/modules/market/screens/MarketProductsScreen.dart';
import 'package:maezum/shared/components/AppTitleWidget.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

import '../../shared/components/constant.dart';
import '../market/bloc/market_cubit.dart';
import '../market/bloc/market_state.dart';
import '../market/screens/MarketCartScreen.dart';

class MarketScreen extends StatelessWidget {
  const MarketScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "البقالة",
          style: TextStyle(color: primaryColor, fontWeight: FontWeight.bold),
        ),
        leading: Icon(PhosphorIcons.storefront(PhosphorIconsStyle.bold)),
        // داخل AppBar في صفحة MarketProductsScreen
        actions: [
          BlocBuilder<MarketCubit, MarketStates>(
            builder: (context, state) {
              var cubit = MarketCubit.get(context);
              int itemsCount = cubit.cartItems.length;

              return Padding(
                padding: const EdgeInsets.only(left: 15, top: 8),
                child: InkWell(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const MarketCartScreen(),
                      ),
                    );
                  },
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      // الأيقونة الأساسية
                      const Icon(
                        Icons.shopping_cart_outlined,
                        color: Colors.black,
                        size: 28,
                      ),

                      // الدائرة الحمراء (تظهر فقط لو في منتجات)
                      if (itemsCount > 0)
                        Positioned(
                          top: 0,
                          right: 0,
                          child: Container(
                            padding: const EdgeInsets.all(4),
                            decoration: const BoxDecoration(
                              color: Colors.red,
                              shape: BoxShape.circle,
                            ),
                            constraints: const BoxConstraints(
                              minWidth: 18,
                              minHeight: 18,
                            ),
                            child: Text(
                              '$itemsCount',
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: IconThemeData(color: primaryColor),
      ),
      body: MarketProductsScreen(),
    );
  }
}
