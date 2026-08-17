import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:maezum/shared/components/constant.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

// تأكد من صحة مسارات الملفات عندك
import '../bloc/market_cubit.dart';
import '../bloc/market_state.dart';
import 'MarketCartScreen.dart';
import 'MarketProductDetails.dart';

class MarketProductsScreen extends StatelessWidget {
  const MarketProductsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      // تشغيل الكيوبيت وجلب البيانات فور فتح الصفحة
      create: (context) => MarketCubit()
        ..getCategories()
        ..getMarketProducts(),
      child: BlocConsumer<MarketCubit, MarketStates>(
        listener: (context, state) {},
        builder: (context, state) {
          var cubit = MarketCubit.get(context);
          // جلب المنتجات المفلترة بناءً على القسم المختار
          final filteredItems = cubit.getFilteredProducts();

          return Directionality(
            textDirection: TextDirection.rtl,
            child: Scaffold(
              backgroundColor: Colors.grey[50],
              appBar: AppBar(
                backgroundColor: Colors.white,
                elevation: 0,
                centerTitle: false,
                title: Text(
                  "البقالة",
                  style: TextStyle(
                    color: primaryColor,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                leading: Icon(
                  PhosphorIcons.storefront(PhosphorIconsStyle.bold),
                  color: primaryColor,
                ),
                actions: [
                  // استدعاء أيقونة السلة مع الـ Badge
                  _buildCartBadge(context, cubit),
                ],
              ),
              body: Column(
                children: [
                  const SizedBox(height: 10),

                  // شريط الأقسام (Categories)
                  if (state is MarketGetCategoriesLoadingState)
                    const LinearProgressIndicator()
                  else
                    _buildCategoryList(cubit),

                  const SizedBox(height: 10),

                  // شبكة المنتجات (Products Grid)
                  Expanded(
                    child: state is MarketGetProductsLoadingState
                        ? const Center(child: CircularProgressIndicator())
                        : filteredItems.isEmpty
                        ? _buildEmptyState()
                        : GridView.builder(
                            padding: const EdgeInsets.all(16),
                            gridDelegate:
                                const SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: 2,
                                  crossAxisSpacing: 15,
                                  mainAxisSpacing: 15,
                                  childAspectRatio: 0.7,
                                ),
                            itemCount: filteredItems.length,
                            itemBuilder: (context, index) {
                              final item = filteredItems[index];
                              return InkWell(
                                onTap: () =>
                                    _navigateToDetails(context, cubit, item),
                                child: _buildProductCard(context, item, cubit),
                              );
                            },
                          ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  // ميثود أيقونة السلة (Badge)
  Widget _buildCartBadge(BuildContext context, MarketCubit cubit) {
    int itemsCount = cubit.cartItems.length;
    return Padding(
      padding: const EdgeInsets.only(left: 15, top: 8),
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => BlocProvider.value(
                value: cubit, // تمرير الـ instance الحالي لصفحة السلة
                child: const MarketCartScreen(),
              ),
            ),
          );
        },
        child: Stack(
          alignment: Alignment.center,
          children: [
            const Icon(
              Icons.shopping_cart_outlined,
              color: Colors.black,
              size: 28,
            ),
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
  }

  // ميثود الانتقال لصفحة التفاصيل
  void _navigateToDetails(
    BuildContext context,
    MarketCubit cubit,
    dynamic item,
  ) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => BlocProvider.value(
          value: cubit,
          child: MarketProductDetails(product: item),
        ),
      ),
    );
  }

  // تصميم قائمة الأقسام (Chips)
  Widget _buildCategoryList(MarketCubit cubit) {
    return SizedBox(
      height: 55,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        itemCount: cubit.categoriesList.length + 1,
        itemBuilder: (context, index) {
          bool isAll = index == 0;
          String categoryName = isAll
              ? "الكل"
              : (cubit.categoriesList[index - 1].nameAr ?? "قسم");
          int categoryId = isAll
              ? 0
              : (cubit.categoriesList[index - 1].id ?? 0);
          bool isSelected = cubit.selectedCategoryId == categoryId;

          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 5),
            child: ChoiceChip(
              label: Text(categoryName),
              selected: isSelected,
              onSelected: (val) => cubit.changeCategory(categoryId),
              selectedColor: primaryColor,
              backgroundColor: Colors.white,
              labelStyle: TextStyle(
                color: isSelected ? Colors.white : Colors.black87,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
                side: BorderSide(
                  color: isSelected ? primaryColor : Colors.grey[300]!,
                ),
              ),
              showCheckmark: false,
            ),
          );
        },
      ),
    );
  }

  // تصميم كارت المنتج
  Widget _buildProductCard(
    BuildContext context,
    dynamic item,
    MarketCubit cubit,
  ) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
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
          Expanded(
            child: ClipRRect(
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(15),
              ),
              child: CachedNetworkImage(
                imageUrl: item.image ?? "",
                width: double.infinity,
                fit: BoxFit.cover,
                placeholder: (context, url) =>
                    Container(color: Colors.grey[100]),
                errorWidget: (context, url, error) =>
                    const Icon(Icons.image_not_supported),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(10.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.arName ?? "",
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                Text(
                  "${item.price} ريال",
                  style: TextStyle(
                    color: primaryColor,
                    fontWeight: FontWeight.w900,
                    fontSize: 15,
                  ),
                ),
                const SizedBox(height: 8),
                SizedBox(
                  width: double.infinity,
                  height: 35,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: orangeColor,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      elevation: 0,
                    ),
                    onPressed: () => _navigateToDetails(context, cubit, item),
                    child: const Text(
                      "التفاصيل",
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.inventory_2_outlined, size: 80, color: Colors.grey[300]),
          const SizedBox(height: 10),
          const Text(
            "لا توجد منتجات حالياً",
            style: TextStyle(color: Colors.grey),
          ),
        ],
      ),
    );
  }
}
