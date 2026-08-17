import 'package:flutter/material.dart';
import 'package:maezum/modules/widgets/SctionTitle.dart';
import 'package:maezum/shared/util/size_config.dart';

class TorathCheefs extends StatelessWidget {
  const TorathCheefs({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Image> images = [
      // Image(image: AssetImage('asset/images/cheef_cap.png'),width: SizeConfig.defaultSize! *3.5,fit: BoxFit.fill,),
      Image(
        image: AssetImage('asset/images/chef/1.jpg'),
        width: SizeConfig.defaultSize! * 3.5,
        fit: BoxFit.fill,
      ),
      Image(
        image: AssetImage('asset/images/chef/2.jpg'),
        width: SizeConfig.defaultSize! * 3.5,
        fit: BoxFit.fill,
      ),
      Image(
        image: AssetImage('asset/images/chef/3.jpg'),
        width: SizeConfig.defaultSize! * 3.5,
        fit: BoxFit.fill,
      ),
      Image(
        image: AssetImage('asset/images/chef/4.jpg'),
        width: SizeConfig.defaultSize! * 3.5,
        fit: BoxFit.fill,
      ),
      Image(
        image: AssetImage('asset/images/chef/5.jpg'),
        width: SizeConfig.defaultSize! * 3.5,
        fit: BoxFit.fill,
      ),
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionTitleScreen(title: "تراث الشيف"),
        SizedBox(
          height: SizeConfig.defaultSize! * 2,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: images.length,
            itemBuilder: (context, index) {
              return Card(
                clipBehavior: Clip.antiAlias,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                elevation: 4,
                child: images[index],
              );
            },
          ),
        ),
      ],
    );
  }
}
