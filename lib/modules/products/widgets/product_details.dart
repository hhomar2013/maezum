import 'dart:convert';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:maezum/modules/bloc/cubit.dart';
import 'package:maezum/modules/bloc/states.dart';
import 'package:maezum/shared/components/constant.dart';

class ProductDetailsScreen extends StatelessWidget {
  final Map<String, dynamic> product;

  const ProductDetailsScreen({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AppCubit, AppStates>(
      builder: (context, state) {
        List variations = product['variants'] ?? [];
        var cubit = AppCubit.get(context);

        final basePrice = double.tryParse(product['price'].toString()) ?? 0.0;
        final totalPrice = cubit.calculateTotalPrice(basePrice, variations);

        return Directionality(
          textDirection: TextDirection.rtl,
          child: Scaffold(
            appBar: AppBar(
              title: Text(product['nameAr'] ?? 'تفاصيل المنتج'),
              centerTitle: true,
            ),
            body: Padding(
              padding: const EdgeInsets.all(16),
              child: ListView(
                clipBehavior: Clip.antiAlias,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(15),
                    child: CachedNetworkImage(
                      imageUrl: product['image'] ?? '',
                      height: 200,
                      width: double.infinity,
                      fit: BoxFit.cover,
                      placeholder: (context, url) =>
                          const Center(child: CircularProgressIndicator()),
                      errorWidget: (context, url, error) =>
                          const Icon(Icons.error),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    product['nameAr'] ?? '',
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),

                  /// ✅ السعر النهائي
                  Text(
                    "${totalPrice.toStringAsFixed(2)} ${product['currency'] ?? ''}",
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.deepOrange,
                    ),
                  ),
                  const SizedBox(height: 16),

                  /// ✅ الزرائر (الاختيارات)
                  if (variations.isNotEmpty)
                    ...variations.map((variant) {
                      final attrName = variant['attribute']['name']['ar'];
                      final options = (variant['options'] is String)
                          ? jsonDecode(variant['options']) as List<dynamic>
                          : variant['options'];

                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            attrName,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Wrap(
                            spacing: 8,
                            children: options.map<Widget>((option) {
                              final optionName = option['name']['ar'];
                              final isSelected =
                                  cubit.selectedOptions[attrName] == optionName;
                              final extraPrice =
                                  double.tryParse(option['price'].toString()) ??
                                  0.0;
                              final displayPrice = (basePrice + extraPrice)
                                  .toStringAsFixed(2);

                              return ChoiceChip(
                                padding: EdgeInsets.all(15),
                                clipBehavior: Clip.antiAlias,
                                selectedColor: Colors.orangeAccent,
                                backgroundColor: Colors.transparent,
                                elevation: 1,
                                label: Column(
                                  children: [
                                    Text(
                                      optionName,
                                      style: TextStyle(color: primaryColor),
                                    ),
                                    // Text("+ ${option['price']}"),
                                  ],
                                ),
                                selected: isSelected,
                                onSelected: (selected) {
                                  cubit.selectOption(attrName, optionName);
                                },
                              );
                            }).toList(),
                          ),
                          const SizedBox(height: 16),
                        ],
                      );
                    }).toList(),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
