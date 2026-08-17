import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:maezum/modules/bloc/cheef_cubit.dart';
import 'package:maezum/modules/bloc/cheef_state.dart';
import 'package:maezum/modules/cheefs/widgets/chef_product_details.dart';
import 'package:maezum/shared/components/constant.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

class ChefProductScreen extends StatelessWidget {
  final Map<dynamic, dynamic>? chifInfo;

  ChefProductScreen(this.chifInfo, {super.key});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: BlocConsumer<cheefCubit, CheefState>(
        listener: (context, state) {},
        builder: (context, state) {
          var cubit = cheefCubit.get(context);

          // تأكد من تهيئة القسم المختار
          if (cubit.selectedCategoryId == null) {
            cubit.cheefID = chifInfo?['id'];
            cubit.changeSelectedCategory(0);
          }

          return Scaffold(
            backgroundColor: Colors.grey[50], // خلفية هادئة تبرز الكروت
            appBar: _buildAppBar(context),
            body: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 10),
                _buildCategoryList(cubit),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 12),
                  child: Text(
                    "الأصناف المتاحة",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ),
                Expanded(child: _buildProductGrid(cubit)),
              ],
            ),
          );
        },
      ),
    );
  }

  // --- AppBar مخصص ونظيف ---
  PreferredSizeWidget _buildAppBar(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      centerTitle: true,
      title: Text(
        "${chifInfo?['nameAr']}",
        style: TextStyle(
          color: Colors.black,
          fontWeight: FontWeight.w800,
          fontSize: 20,
        ),
      ),
      leading: IconButton(
        icon: Icon(
          PhosphorIcons.shoppingCartSimple(PhosphorIconsStyle.regular),
          color: primaryColor,
        ),
        onPressed: () {},
      ),
      actions: [
        IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(
            Icons.arrow_forward_ios,
            color: Colors.black,
            size: 20,
          ),
        ),
      ],
    );
  }

  // --- تصميم قائمة الأقسام (Modern Chips) ---
  Widget _buildCategoryList(cheefCubit cubit) {
    return SizedBox(
      height: 55,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        itemCount: cubit.Categories_list.length + 1,
        itemBuilder: (context, index) {
          bool isAll = index == 0;
          bool isSelected = isAll
              ? cubit.selectedCategoryId == 0
              : cubit.selectedCategoryId == cubit.Categories_list[index - 1].id;

          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4),
            child: ChoiceChip(
              label: Row(
                children: [
                  if (isAll)
                    Icon(
                      Icons.grid_view_rounded,
                      size: 18,
                      color: isSelected ? Colors.white : Colors.grey,
                    )
                  else
                    const SizedBox.shrink(),
                  const SizedBox(width: 4),
                  Text(
                    isAll ? "الكل" : cubit.Categories_list[index - 1].nameAr!,
                  ),
                ],
              ),
              selected: isSelected,
              onSelected: (val) {
                cubit.cheefID = chifInfo?['id'];
                cubit.changeSelectedCategory(
                  isAll ? 0 : cubit.Categories_list[index - 1].id,
                );
              },
              selectedColor: primaryColor,
              backgroundColor: Colors.white,
              labelStyle: TextStyle(
                color: isSelected ? Colors.white : Colors.black87,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(25),
                side: BorderSide(
                  color: isSelected ? primaryColor : Colors.grey[300]!,
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  // --- تصميم شبكة المنتجات (Clean Cards) ---
  Widget _buildProductGrid(cheefCubit cubit) {
    return GridView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 15,
        mainAxisSpacing: 15,
        childAspectRatio: 0.75, // تم ضبط النسبة لتقليل الفراغات
      ),
      itemCount: cubit.products.length,
      itemBuilder: (context, index) {
        final product = cubit.products[index];
        return GestureDetector(
          onTap: () => _navigateToDetails(context, product),
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 10,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // صورة المنتج
                Expanded(
                  child: Stack(
                    children: [
                      Container(
                        width: double.infinity,
                        decoration: BoxDecoration(
                          borderRadius: const BorderRadius.vertical(
                            top: Radius.circular(20),
                          ),
                          image: DecorationImage(
                            image: CachedNetworkImageProvider(
                              product.image ?? '',
                            ),
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      Positioned(
                        top: 8,
                        left: 8,
                        child: CircleAvatar(
                          backgroundColor: Colors.white.withOpacity(0.9),
                          radius: 15,
                          child: Icon(
                            Icons.favorite_border,
                            size: 18,
                            color: Colors.grey[400],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                // بيانات المنتج
                Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        product.nameAr,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 5),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "${product.variations[0].price} ر.س",
                            style: TextStyle(
                              color: primaryColor,
                              fontWeight: FontWeight.w900,
                              fontSize: 15,
                            ),
                          ),
                          Container(
                            decoration: BoxDecoration(
                              color: orangeColor,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: const Icon(
                              Icons.add,
                              color: Colors.white,
                              size: 24,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _navigateToDetails(BuildContext context, dynamic product) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (BuildContext context) => BlocProvider(
          create: (_) => cheefCubit()..loadProduct(product),
          child: ChefProductDetails(product: product),
        ),
      ),
    );
  }
}
