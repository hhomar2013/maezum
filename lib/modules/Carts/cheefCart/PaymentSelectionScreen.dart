import 'package:flutter/material.dart';
import 'package:maezum/models/cheefCartModel.dart';
import 'package:maezum/shared/components/constant.dart';
import 'package:maezum/modules/bloc/cheef_cart_cubit.dart';

class PaymentSelectionScreen extends StatefulWidget {
  final List<CheefCartModel> cartItems;
  final double totalPrice;
  final CheefCartCubit cartCubit;

  const PaymentSelectionScreen({
    super.key,
    required this.cartItems,
    required this.totalPrice,
    required this.cartCubit,
  });

  @override
  State<PaymentSelectionScreen> createState() => _PaymentSelectionScreenState();
}

class _PaymentSelectionScreenState extends State<PaymentSelectionScreen> {
  String selectedMethod = 'cash'; // القيمة الافتراضية

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: Text("طريقة الدفع", style: TextStyle(color: primaryColor)),
          centerTitle: true,
        ),
        body: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "اختر طريقة الدفع المفضلة:",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),

              // اختيار كاش
              _buildPaymentOption(
                id: 'cash',
                title: 'دفع نقدي (كاش)',
                icon: Icons.money,
              ),
              const SizedBox(height: 15),

              // اختيار فيزا
              _buildPaymentOption(
                id: 'card',
                title: 'بطاقة ائتمان (فيزا)',
                icon: Icons.credit_card,
              ),

              const Spacer(),

              // ملخص السعر
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.grey[100],
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text("الإجمالي المطلوب سداده:"),
                    Text(
                      "${widget.totalPrice} ريال",
                      style: TextStyle(
                        color: primaryColor,
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              // زرار حفظ الطلب النهائي
              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: orangeColor,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                  onPressed: () {
                    // هنا بننادي على وظيفة الحفظ من الـ cubit اللي بعتناه
                    widget.cartCubit.saveCheefOrder(widget.cartItems).then((
                      value,
                    ) {
                      // ممكن تطلع رسالة نجاح أو تروح لصفحة تأكيد الطلب
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text("تم تأكيد الطلب بنجاح "),
                          backgroundColor: Colors.green,
                        ),
                      );
                      Navigator.pop(context);
                      // يرجع للسلة
                      widget.cartCubit.clearCartLocal();
                    });
                  },
                  child: const Text(
                    "تأكيد وحفظ الطلب",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPaymentOption({
    required String id,
    required String title,
    required IconData icon,
  }) {
    bool isSelected = selectedMethod == id;
    return InkWell(
      onTap: () => setState(() => selectedMethod = id),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isSelected ? primaryColor.withOpacity(0.1) : Colors.white,
          borderRadius: BorderRadius.circular(15),
          border: Border.all(
            color: isSelected ? primaryColor : Colors.grey[300]!,
            width: 2,
          ),
        ),
        child: Row(
          children: [
            Icon(icon, color: isSelected ? primaryColor : Colors.grey),
            const SizedBox(width: 15),
            Text(
              title,
              style: TextStyle(
                fontSize: 16,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              ),
            ),
            const Spacer(),
            if (isSelected) Icon(Icons.check_circle, color: primaryColor),
          ],
        ),
      ),
    );
  }
}
