import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:maezum/models/PaymentMethodsModel.dart';
import 'package:maezum/shared/components/constant.dart';
import 'package:maezum/shared/network/locale/cash_helper.dart';
import 'package:maezum/shared/network/online/dio_helper.dart';
import 'package:maezum/shared/util/size_config.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';
import 'package:url_launcher/url_launcher.dart';

class PayOutOrderScreen extends StatefulWidget {
  final Map<dynamic, dynamic>? chef;
  final List<PaymentMethodsModel> paymentMethods;

  const PayOutOrderScreen(this.chef, this.paymentMethods, {super.key});

  @override
  State<PayOutOrderScreen> createState() => _PayOutOrderScreenState();
}

class _PayOutOrderScreenState extends State<PayOutOrderScreen> {
  int? selectedId;
  bool paymentDone = false;
  final tokenCustomer = CacheHelper.getData2(key: 'token');
  final userId = CacheHelper.getIntData(key: 'userId');

  /// ====== SAVE METHOD ======
  Future<bool> savePayment({
    required int customerId,
    required int cheefId,
    required int paymentId,
    required String totalPrice,
  }) async {
    if (selectedId == null) return false;

    try {
      final response = await DioHelper.postData(
        url: '/cheef-out-order',
        data: {
          "customer_id": customerId,
          "vendor_id": cheefId,
          "payment_method_id": paymentId,
          "total_price": totalPrice,
          "status": "paid",
        },
        options: Options(headers: {"Authorization": "Bearer $tokenCustomer"}),
      );

      return response.statusCode == 200 || response.statusCode == 201;
    } catch (e) {
      return false;
    }
  }

  /// ====== OPEN WHATSAPP ======
  Future<void> openWhatsApp(String phone) async {
    final cleanPhone = phone.replaceAll('+', '').replaceAll(' ', '');
    final uri = Uri.parse("https://wa.me/$cleanPhone");
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } else {
      throw 'Could not launch WhatsApp';
    }
  }

  @override
  Widget build(BuildContext context) {
    final totalPrice = widget.chef?['price'];

    return Column(
      children: [
        SizedBox(
          height: 80,
          width: double.infinity,
          child: TextButton(
            onPressed: () {
              showBarModalBottomSheet(
                context: context,
                builder: (context) {
                  return StatefulBuilder(
                    builder: (context, setModalState) {
                      return Container(
                        width: double.infinity,
                        height: 400,
                        decoration: const BoxDecoration(
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(15),
                            topRight: Radius.circular(15),
                          ),
                          color: Colors.indigo,
                        ),
                        child: Column(
                          children: [
                            const SizedBox(height: 10),
                            const Padding(
                              padding: EdgeInsets.symmetric(vertical: 10),
                              child: Text(
                                "متابعة الطلب",
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 25,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                            const SizedBox(height: 10),
                            Container(height: 1, color: Colors.white),
                            const SizedBox(height: 10),
                            Text(
                              "المبلغ المطلوب : ${widget.chef?['price']} ريال",
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 20,
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(height: 10),
                            Expanded(
                              child: ListView.builder(
                                itemCount: widget.paymentMethods.length,
                                itemBuilder: (context, index) {
                                  final method = widget.paymentMethods[index];

                                  return RadioListTile<int>(
                                    activeColor: Colors.white,
                                    tileColor: Colors.white10,
                                    title: Text(
                                      method.name,
                                      style: const TextStyle(
                                        color: Colors.white,
                                      ),
                                    ),
                                    value: method.id,
                                    groupValue: selectedId,
                                    onChanged: (value) {
                                      setModalState(() {
                                        selectedId = value;
                                      });
                                      setState(() {});
                                    },
                                  );
                                },
                              ),
                            ),
                            const SizedBox(height: 10),
                            if (selectedId != null)
                              Padding(
                                padding: const EdgeInsets.only(bottom: 15),
                                child: ElevatedButton(
                                  onPressed: () async {
                                    Navigator.pop(context);
                                    final success = await savePayment(
                                      cheefId: widget.chef?['id'],
                                      customerId: userId,
                                      paymentId: selectedId ?? 1,
                                      totalPrice: totalPrice,
                                    );

                                    if (success) {
                                      setState(() {
                                        paymentDone = true;
                                      });
                                    }
                                  },
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.green,
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 40,
                                      vertical: 14,
                                    ),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(15),
                                    ),
                                  ),
                                  child: const Text(
                                    "إتمام الدفع",
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 15,
                                      color: Colors.white,
                                    ),
                                  ),
                                ),
                              ),
                          ],
                        ),
                      );
                    },
                  );
                },
              );
            },
            style: TextButton.styleFrom(
              backgroundColor: Colors.green,
              foregroundColor: Colors.white,
              elevation: 2,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
            ),
            child: paymentDone
                ? Padding(
                    padding: const EdgeInsets.only(top: 15),
                    child: GestureDetector(
                      onTap: () {
                        openWhatsApp(widget.chef?['phone']);
                      },
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(Icons.phone, color: Colors.white),
                          const SizedBox(width: 8),
                          Text(
                            "يمكنك متابعه طلبك مع ${widget.chef?['nameAr']} من خلال الواتساب \n شكراً لكم و نتمنى لكم خدمه جيده 👌✔️",
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  )
                : Center(
                    child: Text(
                      "✔️ أطلب الآن",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
          ),
        ),

        // ====== SHOW CHEF PHONE AFTER PAYMENT ======
      ],
    );
  }
}
