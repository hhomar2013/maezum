import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:maezum/shared/components/constant.dart';
import 'package:toastification/toastification.dart';
import '../bloc/market_cubit.dart';

class MarketProductDetails extends StatefulWidget {
  final dynamic product;

  const MarketProductDetails({Key? key, required this.product})
    : super(key: key);

  @override
  State<MarketProductDetails> createState() => _MarketProductDetailsState();
}

class _MarketProductDetailsState extends State<MarketProductDetails> {
  int quantity = 1;
  int selectedVariationIndex = 0; // افتراضياً نختار أول حجم (وسط مثلاً)

  @override
  Widget build(BuildContext context) {
    // جلب السعر بناءً على الحجم المختار أو السعر الافتراضي
    double currentUnitPrice =
        widget.product.variations != null &&
            widget.product.variations!.isNotEmpty
        ? double.tryParse(
                widget.product.variations![selectedVariationIndex].price
                    .toString(),
              ) ??
              0
        : double.tryParse(widget.product.price.toString()) ?? 0;

    String variationName =
        widget.product.variations != null &&
            widget.product.variations!.isNotEmpty
        ? widget.product.variations![selectedVariationIndex].name ?? ""
        : "";

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: Colors.white,
        body: Stack(
          children: [
            CustomScrollView(
              slivers: [
                SliverAppBar(
                  expandedHeight: 300,
                  pinned: true,
                  elevation: 0,
                  backgroundColor: primaryColor,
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
                    background: CachedNetworkImage(
                      imageUrl: widget.product.image ?? "",
                      fit: BoxFit.cover,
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
                      horizontal: 24,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Text(
                                widget.product.arName ?? "",
                                style: const TextStyle(
                                  fontSize: 24,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                            Text(
                              "$currentUnitPrice ر.س",
                              style: TextStyle(
                                fontSize: 22,
                                color: primaryColor,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Text(
                          widget.product.description ?? "",
                          style: TextStyle(
                            color: Colors.grey[600],
                            height: 1.5,
                            fontSize: 15,
                          ),
                        ),
                        const SizedBox(height: 25),

                        // --- قسم اختيار الأحجام (Variations) ---
                        if (widget.product.variations != null &&
                            widget.product.variations!.isNotEmpty) ...[
                          const Text(
                            "اختر الحجم",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                          const SizedBox(height: 12),
                          SizedBox(
                            height: 45,
                            child: ListView.builder(
                              scrollDirection: Axis.horizontal,
                              itemCount: widget.product.variations!.length,
                              itemBuilder: (context, index) {
                                bool isSelected =
                                    selectedVariationIndex == index;
                                return Padding(
                                  padding: const EdgeInsets.only(left: 10),
                                  child: ChoiceChip(
                                    label: Text(
                                      widget.product.variations![index].name ??
                                          "",
                                    ),
                                    selected: isSelected,
                                    onSelected: (val) {
                                      setState(() {
                                        selectedVariationIndex = index;
                                      });
                                    },
                                    selectedColor: primaryColor,
                                    backgroundColor: Colors.grey[100],
                                    labelStyle: TextStyle(
                                      color: isSelected
                                          ? Colors.white
                                          : Colors.black,
                                      fontWeight: isSelected
                                          ? FontWeight.bold
                                          : FontWeight.normal,
                                    ),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                    showCheckmark: false,
                                  ),
                                );
                              },
                            ),
                          ),
                          const SizedBox(height: 25),
                        ],

                        const Text(
                          "الكمية المطلوبة",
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
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              IconButton(
                                onPressed: () {
                                  if (quantity > 1) setState(() => quantity--);
                                },
                                icon: const Icon(
                                  Icons.remove,
                                  color: Colors.red,
                                ),
                              ),
                              Text(
                                "$quantity",
                                style: const TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              IconButton(
                                onPressed: () => setState(() => quantity++),
                                icon: const Icon(
                                  Icons.add,
                                  color: Colors.green,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 120),
                      ],
                    ),
                  ),
                ),
              ],
            ),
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
                  ),
                  onPressed: () {
                    var cubit = MarketCubit.get(context);

                    // إرسال المنتج للسلة مع مراعاة الحجم والسعر المختار
                    cubit.addToCartLocal(
                      product: widget.product,
                      quantity: quantity,
                      // هنا نمرر السعر والحجم المختار للكيوبيت
                      selectedPrice: currentUnitPrice,
                      selectedVariation: variationName,
                    );

                    toastification.show(
                      context: context,
                      title: Text(
                        "تمت إضافة ${widget.product.arName} ($variationName) للسلة",
                      ),
                      type: ToastificationType.success,
                      autoCloseDuration: const Duration(seconds: 2),
                    );
                    // Navigator.pop(context);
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
                      Text(
                        "الإجمالي: ${(currentUnitPrice * quantity).toStringAsFixed(2)} ر.س",
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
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
  }
}
