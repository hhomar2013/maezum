// import 'package:cached_network_image/cached_network_image.dart';
// import 'package:flutter/material.dart';
// // import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:maezum/models/PaymentMethodsModel.dart';
// // import 'package:maezum/modules/bloc/states.dart';
// // import 'package:maezum/shared/components/constant.dart';
// import 'package:maezum/shared/util/size_config.dart';
//
// class PaymentWidget extends StatelessWidget {
//   final List<PaymentMethodsModel> paymentMethods;
//   const PaymentWidget(this.paymentMethods, {super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.center,
//       children: [
//         Row(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Icon(Icons.security, color: Colors.green, size: 18),
//             SizedBox(width: 5),
//             Text(
//               "طرق دفع آمنة",
//               style: TextStyle(color: Colors.green, fontSize: 18),
//             ),
//           ],
//         ),
//         SizedBox(
//           height: SizeConfig.defaultSize,
//           child: GridView.count(
//             padding: EdgeInsets.symmetric(horizontal: 30),
//             crossAxisCount: 4,
//             children: List.generate(paymentMethods.length, (index) {
//               return CircleAvatar(
//                 child: CachedNetworkImage(
//                   imageUrl: paymentMethods[index].image,
//                   height: SizeConfig.defaultSize! * 1.5,
//                   width: SizeConfig.defaultSize! * 1.5,
//                   fit: BoxFit.fill,
//                   placeholder: (context, url) =>
//                       Center(child: CircularProgressIndicator()),
//                 ),
//               );
//             }),
//           ),
//         ),
//
//
//       ],
//     );
//   }
// }
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:maezum/models/PaymentMethodsModel.dart';
import 'package:maezum/shared/util/size_config.dart';

class PaymentWidget extends StatelessWidget {
  final List<PaymentMethodsModel> paymentMethods;

  const PaymentWidget(this.paymentMethods, {super.key});

  @override
  Widget build(BuildContext context) {
    if (paymentMethods.isEmpty) {
      return const SizedBox.shrink();
    }

    final double baseSize = SizeConfig.defaultSize ?? 16.0;
    final int rowCount = (paymentMethods.length / 4).ceil();
    final double gridHeight = rowCount * (baseSize * 2.4) + ((rowCount - 1) * 10);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisSize: MainAxisSize.min,
      children: [
        const Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.security, color: Colors.green, size: 18),
            SizedBox(width: 6),
            Text(
              "طرق دفع آمنة",
              style: TextStyle(
                color: Colors.green,
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        SizedBox(
          height: gridHeight,
          child: GridView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 30),
            physics: const NeverScrollableScrollPhysics(),
            itemCount: paymentMethods.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 4,
              crossAxisSpacing: 12,
              mainAxisSpacing: 10,
              childAspectRatio: 1,
            ),
            itemBuilder: (context, index) {
              final method = paymentMethods[index];

              return Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white,
                  border: Border.all(color: Colors.grey.shade300),
                ),
                padding: const EdgeInsets.all(6),
                child: ClipOval(
                  child: CachedNetworkImage(
                    imageUrl: method.image,
                    fit: BoxFit.contain,
                    placeholder: (context, url) => const Center(
                      child: SizedBox(
                        width: 16,
                        height: 16,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      ),
                    ),
                    errorWidget: (context, url, error) => const Icon(
                      Icons.payment,
                      size: 18,
                      color: Colors.grey,
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
