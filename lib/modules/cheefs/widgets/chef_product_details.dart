import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:maezum/models/vendor_items_model.dart';
import 'package:maezum/modules/bloc/cheef_cart_cubit.dart';
import 'package:maezum/modules/bloc/cheef_cubit.dart';
import 'package:maezum/modules/bloc/cheef_state.dart';
import 'package:maezum/modules/bloc/cubit.dart';
import 'package:maezum/shared/components/constant.dart';
import 'package:maezum/shared/network/locale/cash_helper.dart';
import 'package:toastification/toastification.dart';
//
// class ChefProductDetails extends StatelessWidget {
//   final VendorItemsModel product;
//
//   const ChefProductDetails({Key? key, required this.product}) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     return BlocConsumer<cheefCubit, CheefState>(
//       listener: (context, state) {
//         if (state is StoreCartSuccessState) {
//           Toastification().show(title: const Text("تم الإضافة في السله"));
//         }
//         if (state is StoreCartErrorState) {
//           Toastification().show(
//             title: Text("${state.error}"),
//             icon: Icon(Icons.close, color: Colors.red),
//           );
//         }
//       },
//       builder: (context, state) {
//         List variations = product.variations ?? [];
//         cheefCubit cubit = cheefCubit.get(context);
//         if (cubit.quantities.isEmpty && variations.isNotEmpty) {
//           cubit.initQuantities(variations.length);
//         }
//
//         return Scaffold(
//           body: Directionality(
//             textDirection: TextDirection.rtl,
//             child: CustomScrollView(
//               slivers: [
//                 SliverAppBar(
//                   backgroundColor: Colors.transparent,
//                   // iconTheme: IconThemeData(
//                   //   color: Colors.white,
//                   //   size: 30,
//                   //   weight: 100,
//                   // ),
//                   leading: Padding(
//                     padding: const EdgeInsets.all(6),
//                     child: CircleAvatar(
//                       backgroundColor: Colors.white54,
//                       child: IconButton(
//                         onPressed: () => Navigator.pop(context),
//                         icon: Icon(Icons.arrow_back_ios_new_outlined),
//                       ),
//                     ),
//                   ),
//
//                   clipBehavior: Clip.antiAlias,
//                   expandedHeight: 200,
//                   floating: false,
//                   pinned: true,
//                   flexibleSpace: FlexibleSpaceBar(
//                     stretchModes: [StretchMode.blurBackground],
//                     background: ClipRRect(
//                       borderRadius: BorderRadius.only(
//                         bottomLeft: Radius.circular(16),
//                         bottomRight: Radius.circular(16),
//                       ),
//                       child: CachedNetworkImage(
//                         imageUrl: product.image ?? "",
//                         width: double.infinity,
//                         height: double.infinity,
//                         fit: BoxFit.cover,
//                       ),
//                     ),
//                   ),
//                 ),
//
//                 // باقي التفاصيل
//                 SliverToBoxAdapter(
//                   child: Padding(
//                     padding: const EdgeInsets.all(16.0),
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         // الاسم
//                         Text(
//                           product.nameAr ?? "",
//                           style: TextStyle(
//                             fontSize: 22,
//                             fontWeight: FontWeight.bold,
//                           ),
//                         ),
//                         SizedBox(height: 8),
//
//                         // السعر
//                         if (variations.isNotEmpty) ...[
//                           Text(
//                             "${variations[cubit.selectedVariantIndex].price} ريال ",
//                             style: TextStyle(fontSize: 18, color: Colors.green),
//                           ),
//                           SizedBox(height: 12),
//
//                           // التحكم في الكمية
//                           Row(
//                             children: [
//                               IconButton(
//                                 onPressed: () {
//                                   cubit.decreaseQty(cubit.selectedVariantIndex);
//                                 },
//                                 icon: Icon(
//                                   Icons.remove_circle,
//                                   color: Colors.red,
//                                 ),
//                               ),
//                               Text(
//                                 "${cubit.quantities[cubit.selectedVariantIndex]}",
//                                 style: TextStyle(
//                                   fontSize: 18,
//                                   fontWeight: FontWeight.bold,
//                                 ),
//                               ),
//                               IconButton(
//                                 onPressed: () {
//                                   cubit.increaseQty(cubit.selectedVariantIndex);
//                                 },
//                                 icon: Icon(
//                                   Icons.add_circle,
//                                   color: Colors.green,
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ],
//
//                         SizedBox(height: 20),
//
//                         // الـ Variants
//                         Wrap(
//                           spacing: 8,
//                           children: List.generate(variations.length, (index) {
//                             final variation = variations[index];
//                             return ChoiceChip(
//                               label: Text(
//                                 variation.name ?? "Option",
//                                 style: TextStyle(
//                                   color:
//                                       cubit.selectedVariantIndex == index
//                                           ? Colors.white
//                                           : Colors.black,
//                                 ),
//                               ),
//                               selectedColor: primaryColor,
//                               selected: cubit.selectedVariantIndex == index,
//                               showCheckmark: false,
//                               onSelected: (value) {
//                                 if (value) {
//                                   cubit.changeVariantIndex(index);
//                                 }
//                               },
//                             );
//                           }),
//                         ),
//                       ],
//                     ),
//                   ),
//                 ),
//
//                 // زرار إضافة للأوردر + الإجمالي
//                 SliverFillRemaining(
//                   hasScrollBody: false,
//                   child: Align(
//                     alignment: Alignment.bottomCenter,
//                     child: Padding(
//                       padding: const EdgeInsets.all(16.0),
//                       child: SizedBox(
//                         width: double.infinity,
//                         child: ElevatedButton(
//                           style: ElevatedButton.styleFrom(
//                             backgroundColor: Colors.orangeAccent,
//                             padding: EdgeInsets.symmetric(
//                               vertical: 14,
//                               horizontal: 20,
//                             ),
//                             shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadius.circular(12),
//                             ),
//                           ),
//                           onPressed: () {
//                             final selectedIndex = cubit.selectedVariantIndex;
//                             final selectedVariation = variations[selectedIndex];
//                             final qty = cubit.quantities[selectedIndex];
//                             final price =
//                                 double.tryParse(
//                                   selectedVariation.price.toString(),
//                                 ) ??
//                                 0;
//                             final total = price * qty;
//                             final userId = CacheHelper.getIntData(
//                               key: 'userId',
//                             );
//                             final tokenCustomer = CacheHelper.getData2(
//                               key: 'token',
//                             );
//                             final itemId = int.parse(product.id.toString());
//                             cubit.storeToCart(
//                               customerId: userId,
//                               itemId: itemId,
//                               itemVariationId: selectedVariation.id!,
//                               quantity: qty,
//                               price: price,
//                               total: total,
//                               token: tokenCustomer,
//                             );
//                           },
//                           child: Row(
//                             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                             children: [
//                               Text(
//                                 "إضافة للأوردر",
//                                 style: TextStyle(
//                                   fontSize: 18,
//                                   fontWeight: FontWeight.bold,
//                                 ),
//                               ),
//                               Text(
//                                 "الإجمالي: ${(double.tryParse(variations[cubit.selectedVariantIndex].price.toString()) ?? 0) * cubit.quantities[cubit.selectedVariantIndex]} ريال",
//                                 style: TextStyle(
//                                   fontSize: 16,
//                                   fontWeight: FontWeight.bold,
//                                   color: Colors.white,
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),
//                       ),
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         );
//       },
//     );
//   }
// }

class ChefProductDetails extends StatelessWidget {
  final VendorItemsModel product;

  const ChefProductDetails({Key? key, required this.product}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<cheefCubit, CheefState>(
      listener: (context, state) {
        if (state is StoreCartSuccessState) {
          toastification.show(
            context: context,
            title: const Text("تم الإضافة للسلة بنجاح"),
            type: ToastificationType.success,
            autoCloseDuration: const Duration(seconds: 3),
          );
        }
        if (state is StoreCartErrorState) {
          toastification.show(
            context: context,
            title: Text("${state.error}"),
            type: ToastificationType.error,
          );
        }
      },
      builder: (context, state) {
        List variations = product.variations ?? [];
        cheefCubit cubit = cheefCubit.get(context);

        if (cubit.quantities.isEmpty && variations.isNotEmpty) {
          cubit.initQuantities(variations.length);
        }

        return Scaffold(
          backgroundColor: Colors.white,
          body: Directionality(
            textDirection: TextDirection.rtl,
            child: Stack(
              children: [
                CustomScrollView(
                  slivers: [
                    SliverAppBar(
                      expandedHeight: 300,
                      pinned: true,
                      elevation: 0,
                      leading: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: CircleAvatar(
                          backgroundColor: Colors.white.withOpacity(0.8),
                          child: IconButton(
                            icon: const Icon(
                              Icons.arrow_back_ios_new,
                              size: 18,
                              color: Colors.black,
                            ),
                            onPressed: () => Navigator.pop(context),
                          ),
                        ),
                      ),
                      flexibleSpace: FlexibleSpaceBar(
                        background: Stack(
                          fit: StackFit.expand,
                          children: [
                            CachedNetworkImage(
                              imageUrl: product.image ?? "",
                              fit: BoxFit.cover,
                            ),
                            // تظليل خفيف للصورة من الأسفل
                            Container(
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  begin: Alignment.bottomCenter,
                                  end: Alignment.topCenter,
                                  colors: [
                                    Colors.black.withOpacity(0.6),
                                    Colors.transparent,
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    SliverToBoxAdapter(
                      child: Container(
                        transform: Matrix4.translationValues(0, -30, 0),
                        decoration: const BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.vertical(
                            top: Radius.circular(30),
                          ),
                        ),
                        padding: const EdgeInsets.symmetric(
                          vertical: 40,
                          horizontal: 20,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // الاسم والسعر الأساسي
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(
                                  child: Text(
                                    product.nameAr ?? "",
                                    style: const TextStyle(
                                      fontSize: 22,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ),
                                Text(
                                  "${variations[cubit.selectedVariantIndex].price} ر.س",
                                  style: TextStyle(
                                    fontSize: 22,
                                    color: primaryColor,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 10),

                            Text(
                              product.description ?? "",
                              style: TextStyle(
                                color: Colors.grey[600],
                                height: 1.5,
                              ),
                            ),

                            const SizedBox(height: 25),
                            const Text(
                              "الاختيارات المتاحة",
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                            const SizedBox(height: 12),

                            // --- الـ Variants بشكل أنيق ---
                            Wrap(
                              spacing: 10,
                              children: List.generate(variations.length, (
                                index,
                              ) {
                                final isSelected =
                                    cubit.selectedVariantIndex == index;
                                return InkWell(
                                  onTap: () => cubit.changeVariantIndex(index),
                                  child: AnimatedContainer(
                                    duration: const Duration(milliseconds: 300),
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 20,
                                      vertical: 10,
                                    ),
                                    decoration: BoxDecoration(
                                      color: isSelected
                                          ? primaryColor
                                          : Colors.grey[100],
                                      borderRadius: BorderRadius.circular(15),
                                      border: Border.all(
                                        color: isSelected
                                            ? primaryColor
                                            : Colors.transparent,
                                      ),
                                    ),
                                    child: Text(
                                      variations[index].name ?? "خيار",
                                      style: TextStyle(
                                        color: isSelected
                                            ? Colors.white
                                            : Colors.black87,
                                        fontWeight: isSelected
                                            ? FontWeight.bold
                                            : FontWeight.normal,
                                      ),
                                    ),
                                  ),
                                );
                              }),
                            ),

                            const SizedBox(height: 30),

                            // --- التحكم في الكمية بشكل Modern ---
                            const Text(
                              "الكمية",
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                            const SizedBox(height: 12),
                            Container(
                              width: 140,
                              decoration: BoxDecoration(
                                color: Colors.grey[100],
                                borderRadius: BorderRadius.circular(15),
                              ),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  IconButton(
                                    onPressed: () => cubit.decreaseQty(
                                      cubit.selectedVariantIndex,
                                    ),
                                    icon: const Icon(Icons.remove),
                                    color: primaryColor,
                                  ),
                                  Text(
                                    "${cubit.quantities[cubit.selectedVariantIndex]}",
                                    style: const TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  IconButton(
                                    onPressed: () => cubit.increaseQty(
                                      cubit.selectedVariantIndex,
                                    ),
                                    icon: const Icon(Icons.add),
                                    color: primaryColor,
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(
                              height: 100,
                            ), // مساحة عشان الزرار اللي تحت
                          ],
                        ),
                      ),
                    ),
                  ],
                ),

                // --- زرار الإضافة للأوردر (Floating at Bottom) ---
                Align(
                  alignment: Alignment.bottomCenter,
                  child: Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 10,
                          offset: const Offset(0, -5),
                        ),
                      ],
                    ),
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: orangeColor,
                        minimumSize: const Size(double.infinity, 55),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(18),
                        ),
                        elevation: 5,
                      ),
                      onPressed: () {
                        final selectedIndex = cubit.selectedVariantIndex;
                        final selectedVariation = variations[selectedIndex];
                        final qty = cubit.quantities[selectedIndex];
                        final price =
                            double.tryParse(
                              selectedVariation.price.toString(),
                            ) ??
                            0;
                        final total = price * qty;
                        final userId = CacheHelper.getIntData(key: 'userId');
                        final tokenCustomer = CacheHelper.getData2(
                          key: 'token',
                        );
                        final itemId = int.parse(product.id.toString());
                        cubit.storeToCart(
                          customerId: userId,
                          itemId: itemId,
                          itemVariationId: selectedVariation.id!,
                          quantity: qty,
                          price: price,
                          total: total,
                          token: tokenCustomer,
                        );
                      },
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            "إضافة إلى السلة",
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.2),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Text(
                              "الإجمالي: ${(double.tryParse(variations[cubit.selectedVariantIndex].price.toString()) ?? 0) * cubit.quantities[cubit.selectedVariantIndex]} ر.س",
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
