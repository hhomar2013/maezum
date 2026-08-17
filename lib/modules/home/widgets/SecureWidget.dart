import 'package:flutter/material.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:maezum/shared/util/size_config.dart';

class SecureWidget extends StatelessWidget {
  const SecureWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.symmetric(horizontal: 15, vertical: 5),
      clipBehavior: Clip.antiAlias,
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      color: Colors.blueGrey.shade50,
      child: Container(
        height: SizeConfig.defaultSize! * 2.5,
        width: double.maxFinite,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Image.asset(
              "asset/images/check_2.png",
              fit: BoxFit.fill,
              width: SizeConfig.defaultSize! * .6,
            ),
            Padding(
              padding: const EdgeInsets.all(10),
              child: Text(
                'هذا الموقع موثق من وزاره التجارة و الاستثمار',
                style: TextStyle(fontSize: 15),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(
                    "asset/images/vat.png",
                    fit: BoxFit.fill,
                    width: SizeConfig.defaultSize! * .8,
                  ),
                  Image.asset(
                    "asset/images/min.png",
                    fit: BoxFit.fill,
                    width: SizeConfig.defaultSize! * 1.2,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
