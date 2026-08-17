import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:maezum/modules/Carts/cheefCart/order_create_screen.dart';
import 'package:maezum/modules/bloc/OrderCreateCubit.dart';
import 'package:maezum/modules/bloc/cheef_cart_cubit.dart';
import 'package:maezum/modules/bloc/cheef_cart_state.dart';
import 'package:maezum/shared/components/constant.dart';
import 'package:maezum/shared/components/customInputText.dart';
import '../../../models/cheefCartModel.dart';
import 'PaymentSelectionScreen.dart';

class CheefCartScreen extends StatelessWidget {
  const CheefCartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => CheefCartCubit()..getCart(),
      child: BlocConsumer<CheefCartCubit, CheefCartState>(
        listener: (context, state) {},
        builder: (context, state) {
          final cubit = CheefCartCubit.get(context);

          return Directionality(
            textDirection: TextDirection.rtl,
            child: Scaffold(
              backgroundColor: Colors.grey[50], // خلفية فاتحة جداً تبرز الكروت
              appBar: AppBar(
                title: Text(
                  'سلة المشتريات',
                  style: TextStyle(
                    fontWeight: FontWeight.w700,
                    color: primaryColor,
                  ),
                ),
                centerTitle: true,
                backgroundColor: Colors.white,
                elevation: 0,
                leading: IconButton(
                  icon: const Icon(Icons.arrow_back_ios, color: Colors.black),
                  onPressed: () => Navigator.pop(context),
                ),
              ),
              body: cubit.cart.isEmpty
                  ? _buildEmptyCart() // حالة السلة فارغة
                  : Column(
                      children: [
                        const SizedBox(height: 10),
                        Expanded(
                          child: ListView.builder(
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            itemCount: cubit.cart.length,
                            itemBuilder: (context, index) {
                              final item = cubit.cart[index];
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
      ),
    );
  }

  // --- تصميم كارت المنتج داخل السلة ---
  Widget _buildCartItem(dynamic item, CheefCartCubit cubit) {
    return Dismissible(
      key: ValueKey("item-${item.id}"),
      direction: DismissDirection.startToEnd,
      background: Container(
        margin: const EdgeInsets.symmetric(vertical: 8),
        decoration: BoxDecoration(
          color: Colors.red[400],
          borderRadius: BorderRadius.circular(15),
        ),
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 20),
        child: const Icon(Icons.delete_sweep, color: Colors.white, size: 30),
      ),
      onDismissed: (direction) {
        cubit.removeItem(item.id);
        cubit.deleteCartItem(item.id);
      },
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 8),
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
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Row(
            children: [
              // أيقونة توضيحية أو مساحة للصورة لو حبيت تضيفها مستقبلاً
              Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  color: primaryColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                clipBehavior: Clip.antiAlias,
                // child: Icon(Icons.fastfood, color: primaryColor),
                child: CachedNetworkImage(
                  imageUrl: item.image ?? "",
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(width: 15),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.name,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      item.vName,
                      style: TextStyle(fontSize: 13, color: Colors.grey[500]),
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
                      constraints: const BoxConstraints(),
                      padding: const EdgeInsets.all(4),
                      icon: Icon(
                        item.quantity == 1
                            ? Icons.delete_outline_rounded
                            : Icons.remove_circle_outline,
                        color: Colors.red[400],
                        size: 22,
                      ),
                      onPressed: () {
                        if (item.quantity > 1) {
                          cubit.updateQuantityOnServer(
                            item.id,
                            item.quantity - 1,
                          );
                        } else {
                          cubit.deleteCartItem(item.id);
                          cubit.removeItem(item.id);
                        }
                      },
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      child: Text(
                        "${item.quantity}",
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    IconButton(
                      constraints: const BoxConstraints(),
                      padding: const EdgeInsets.all(4),
                      icon: const Icon(
                        Icons.add_circle_outline,
                        color: Colors.green,
                        size: 22,
                      ),
                      onPressed: () {
                        cubit.updateQuantityOnServer(
                          item.id,
                          item.quantity + 1,
                        );
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // --- تصميم الجزء السفلي (Total & Checkout) ---
  Widget _buildCheckoutSection(CheefCartCubit cubit, BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(30)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 15,
            offset: const Offset(0, -5),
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
                  "الإجمالي الكلي",
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.grey,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Text(
                  "${cubit.getTotalPrice()} ر.س",
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w900,
                    color: primaryColor,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: orangeColor,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                  elevation: 2,
                ),
                onPressed: cubit.cart.isNotEmpty
                    ? () {
                        // بننقل الكارت للشاشة اللي بعدها عشان نكمل الدفع
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => PaymentSelectionScreen(
                              cartItems: cubit.cart,
                              totalPrice: cubit.getTotalPrice(),
                              cartCubit:
                                  cubit, // بنبعت الـ cubit عشان نستخدم وظيفة الحفظ
                            ),
                          ),
                        );
                      }
                    : null,
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "متابعة الطلب",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(width: 10),
                    Icon(Icons.arrow_forward_rounded),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // --- واجهة السلة الفارغة ---
  Widget _buildEmptyCart() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.shopping_basket_outlined,
            size: 100,
            color: Colors.grey[300],
          ),
          const SizedBox(height: 20),
          const Text(
            "سلتك فارغة حالياً",
            style: TextStyle(
              fontSize: 18,
              color: Colors.grey,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
