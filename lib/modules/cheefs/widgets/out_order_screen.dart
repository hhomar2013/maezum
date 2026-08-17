import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:maezum/modules/bloc/cheef_cubit.dart';
import 'package:maezum/modules/bloc/cheef_state.dart';
import 'package:maezum/modules/cheefs/widgets/pay_out_order_screen.dart';
import 'package:maezum/shared/components/constant.dart';
import 'package:maezum/shared/components/customBottomSheet.dart';
import 'package:maezum/shared/util/size_config.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:toastification/toastification.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:phosphor_flutter/src/phosphor_icon_data.dart';

class OutOrderScreen extends StatelessWidget {
  Map<dynamic, dynamic>? chef;

  OutOrderScreen(this.chef, {super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<cheefCubit, CheefState>(
      builder: (context, state) {
        final outOrders = cheefCubit.get(context).cheefOutOrder;

        final hasOrder = outOrders.any(
          (order) => order['vendor_id'] == chef?['id'],
        );

        Future<void> openWhatsApp(String phone) async {
          final uri = Uri.parse("https://wa.me/$phone");

          if (await canLaunchUrl(uri)) {
            await launchUrl(uri, mode: LaunchMode.externalApplication);
          } else {
            throw 'Could not launch WhatsApp';
          }
        }

        final cubit = cheefCubit.get(context);
        final payment = cubit.payments;
        return Directionality(
          textDirection: TextDirection.rtl,
          child: Scaffold(
            appBar: AppBar(
              backgroundColor: Colors.white,
              title: Text(
                "${chef?['nameAr']}",
                style: TextStyle(
                  color: primaryColor,
                  fontWeight: FontWeight.bold,
                ),
              ),
              elevation: 0,
            ),
            body: Container(
              height: double.maxFinite,
              width: double.maxFinite,
              decoration: BoxDecoration(
                color: Colors.white70,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 50,
                ),
                child: Column(
                  spacing: 20,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Text(
                        "للطلب الخارجي برجاء تسديد الرسوم و قدرها \n ${chef?['price']} ريال سعودي.",
                        style: TextStyle(
                          fontSize: 20,
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 3,
                        ),
                      ),
                    ),
                    if (chef?['IsOnline'] == "1")
                      outOrders.length > 0
                          ? GestureDetector(
                              onTap: () {
                                openWhatsApp(chef?['phone']);
                              },
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    PhosphorIconsLight.whatsappLogo,
                                    color: Colors.green,
                                    size: 35,
                                  ),
                                  const SizedBox(width: 8),
                                  Text(
                                    "يمكنك متابعه طلبك مع ${chef?['nameAr']} من خلال الواتساب \n شكراً لكم و نتمنى لكم خدمه جيده 👌✔️",
                                    style: TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.green,
                                    ),
                                  ),
                                ],
                              ),
                            )
                          : PayOutOrderScreen(chef, payment),
                  ],
                ),
              ),
            ),
          ),
        );
      },
      listener: (context, state) {},
    );
  }
}
