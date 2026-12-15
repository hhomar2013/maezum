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
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:toastification/toastification.dart';

class CheefsScreen extends StatelessWidget {
  const CheefsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // يفضل قراءة القائمة من خلال BlocBuilder خاص بـ AppCubit إذا كانت تتغير ديناميكياً
    final cheefs = AppCubit.get(context).vendors;

    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        shadowColor: Colors.white,
        leading: Icon(
          PhosphorIcons.chefHat(PhosphorIconsStyle.bold),
          color: primaryColor,
        ),
        title: Text(
          'الشيفات و المطابخ',
          style: TextStyle(color: primaryColor),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15),
            child: CircleAvatar(
              child: IconButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => BlocProvider.value(
                        value: CheefCartCubit.get(context),
                        child: const CheefCartScreen(),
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
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: cheefs.isEmpty
              ? const Center(child: Text('لا يوجد شيفات متاحين حالياً'))
              : GridView.builder(
                  itemCount: cheefs.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    childAspectRatio: 1,
                  ),
                  itemBuilder: (context, index) => _ChefCard(
                    chef: cheefs[index],
                  ),
                ),
        ),
      ),
    );
  }
}

class _ChefCard extends StatelessWidget {
  final Map<String, dynamic> chef; // يفضل استبدالها بـ ChefModel مستقبلاً

  const _ChefCard({required this.chef});

  bool get _isOnline => chef['IsOnline']?.toString() == '1';

  void _showOfflineToast() {
    Toastification().show(
      title: const Text('الشيف غير متاح الاُن'),
      icon: const Icon(Icons.close_outlined, color: Colors.red),
      autoCloseDuration: const Duration(seconds: 3),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(25),
      child: Stack(
        fit: StackFit.expand,
        children: [
          // 1. صورة الشيف
          CachedNetworkImage(
            imageUrl: chef['logo'] ?? '',
            fit: BoxFit.cover,
            placeholder: (context, url) => Container(
              color: Colors.grey.shade200,
              child: const Center(child: CircularProgressIndicator()),
            ),
            errorWidget: (context, url, error) => Container(
              color: Colors.grey.shade300,
              child: const Icon(Icons.restaurant, size: 40, color: Colors.grey),
            ),
          ),

          // 2. مؤشر الحالة (متصل / غير متصل)
          Positioned(
            top: 8,
            left: 8,
            child: Container(
              height: 15,
              width: 15,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: _isOnline ? Colors.lightGreen : Colors.red,
                border: Border.all(color: Colors.white, width: 2),
              ),
            ),
          ),

          // 3. زر طلب المنتجات (السلة)
          Positioned(
            bottom: 8,
            right: 8,
            child: _ActionButton(
              icon: PhosphorIcons.basket(PhosphorIconsStyle.bold),
              onPressed: () {
                if (!_isOnline) {
                  _showOfflineToast();
                  return;
                }
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => BlocProvider(
                      create: (_) =>
                          cheefCubit()..CallCheefCategories(chef['id']),
                      child: ChefProductScreen(chef),
                    ),
                  ),
                );
              },
            ),
          ),

          // 4. زر الطلب الخاص (واتساب)
          Positioned(
            bottom: 8,
            left: 8,
            child: _ActionButton(
              icon: PhosphorIcons.whatsappLogo(PhosphorIconsStyle.bold),
              onPressed: () {
                if (!_isOnline) {
                  _showOfflineToast();
                  return;
                }
                cheefCubit.get(context).getCheefOutOrder(chef['id']);
                navigateTo(context, OutOrderScreen(chef));
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onPressed;

  const _ActionButton({
    required this.icon,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        shape: BoxShape.circle,
      ),
      child: IconButton(
        onPressed: onPressed,
        icon: Icon(icon),
      ),
    );
  }
}