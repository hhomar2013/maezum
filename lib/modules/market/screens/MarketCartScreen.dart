import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:maezum/shared/components/constant.dart';
import 'package:cached_network_image/cached_network_image.dart';

import '../../../models/CartItemModel.dart';
import '../bloc/market_cubit.dart';
import '../bloc/market_state.dart';
import 'MarketPaymentSelection.dart';

class MarketCartScreen extends StatelessWidget {
  const MarketCartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<MarketCubit, MarketStates>(
      listener: (context, state) {
        if (state is MarketAddToCartSuccessState) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text("تم إرسال الطلب بنجاح"),
              backgroundColor: Colors.green,
            ),
          );
          Navigator.pop(context); // الرجوع للماركت بعد نجاح الطلب
        }
      },
      builder: (context, state) {
        var cubit = MarketCubit.get(context);

        return Directionality(
          textDirection: TextDirection.rtl,
          child: Scaffold(
            backgroundColor: Colors.grey[50],
            appBar: AppBar(
              title: const Text(
                'سلة الماركت',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              centerTitle: true,
              backgroundColor: Colors.white,
              elevation: 0,
            ),
            body: cubit.cartItems.isEmpty
                ? _buildEmptyState()
                : Column(
                    children: [
                      Expanded(
                        child: ListView.builder(
                          padding: const EdgeInsets.all(16),
                          itemCount: cubit.cartItems.length,
                          itemBuilder: (context, index) {
                            final item = cubit.cartItems[index];
                            return _buildCartItem(item, cubit);
                          },
                        ),
                      ),
                      _buildCheckoutSection(cubit, context),
                    ],
                  ),
          ),
        );
      },
    );
  }

  // --- كارت المنتج في السلة ---
  Widget _buildCartItem(CartItemModel item, MarketCubit cubit) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          // صورة المنتج
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: CachedNetworkImage(
              imageUrl: item.image,
              width: 70,
              height: 70,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(width: 15),
          // بيانات المنتج
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.name,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 5),
                Text(
                  "${item.price} ريال",
                  style: TextStyle(
                    color: primaryColor,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          // التحكم في الكمية
          Container(
            decoration: BoxDecoration(
              color: Colors.grey[100],
              borderRadius: BorderRadius.circular(10),
            ),
            child: Row(
              children: [
                IconButton(
                  onPressed: () {
                    // ميثود لتقليل الكمية في الكيوبيت
                    cubit.updateQuantity(item.productId, item.quantity - 1);
                  },
                  icon: Icon(
                    item.quantity > 1 ? Icons.remove : Icons.delete_outline,
                    color: Colors.red,
                    size: 20,
                  ),
                ),
                Text(
                  "${item.quantity}",
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                IconButton(
                  onPressed: () {
                    cubit.updateQuantity(item.productId, item.quantity + 1);
                  },
                  icon: const Icon(Icons.add, color: Colors.green, size: 20),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // --- الجزء السفلي (الحساب والدفع) ---
  Widget _buildCheckoutSection(MarketCubit cubit, BuildContext context) {
    // حساب الإجمالي
    double total = cubit.cartItems.fold(
      0,
      (sum, item) => sum + (item.price * item.quantity),
    );

    return Container(
      padding: const EdgeInsets.all(24),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 10,
            offset: Offset(0, -5),
          ),
        ],
      ),
      child: SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  "إجمالي السلة",
                  style: TextStyle(fontSize: 16, color: Colors.grey),
                ),
                Text(
                  "$total ريال",
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w900,
                    color: primaryColor,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: orangeColor,
                minimumSize: const Size(double.infinity, 55),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => MarketPaymentSelection(
                      // الاسم الجديد
                      totalAmount: total,
                      onConfirm: () {
                        cubit.checkOutOrder(
                          customerId: 1,
                          address: "الموقع الافتراضي",
                        );
                        Navigator.pop(context);
                      },
                    ),
                  ),
                );
              },
              child: const Text(
                "تأكيد طلب الماركت",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.shopping_cart_outlined,
            size: 100,
            color: Colors.grey[300],
          ),
          const SizedBox(height: 20),
          const Text(
            "سلة الماركت فارغة",
            style: TextStyle(fontSize: 18, color: Colors.grey),
          ),
        ],
      ),
    );
  }
}
