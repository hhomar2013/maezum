import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:maezum/models/PaymentMethodsModel.dart';
// import 'package:maezum/modules/bloc/states.dart';
// import 'package:maezum/shared/components/constant.dart';
import 'package:maezum/shared/util/size_config.dart';

class PaymentWidget extends StatelessWidget {
  final List<PaymentMethodsModel> paymentMethods;
  const PaymentWidget(this.paymentMethods, {super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.security, color: Colors.green, size: 18),
            SizedBox(width: 5),
            Text(
              "طرق دفع آمنة",
              style: TextStyle(color: Colors.green, fontSize: 18),
            ),
          ],
        ),
        SizedBox(
          height: SizeConfig.defaultSize,
          child: GridView.count(
            padding: EdgeInsets.symmetric(horizontal: 30),
            crossAxisCount: 4,
            children: List.generate(paymentMethods.length, (index) {
              return CachedNetworkImage(
                imageUrl: paymentMethods[index].image,
                height: SizeConfig.defaultSize! * 1.5,
                width: SizeConfig.defaultSize! * 1.5,
                fit: BoxFit.fill,
                placeholder: (context, url) =>
                    Center(child: CircularProgressIndicator()),
              );
            }),
          ),
        ),
      ],
    );
  }
}
