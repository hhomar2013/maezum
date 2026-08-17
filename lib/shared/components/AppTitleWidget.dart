import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:maezum/modules/bloc/AppSettingCubit.dart';
import 'package:maezum/modules/bloc/AppSettingsState.dart';
import 'package:maezum/shared/network/locale/cash_helper.dart';

import 'constant.dart';

class AppTitleWidget extends StatelessWidget {
  final double? fontSize;
  final FontWeight? fontWeight;
  final Color? color;
  final bool isArabic;

  const AppTitleWidget({
    super.key,
    this.fontSize,
    this.fontWeight,
    this.color,
    this.isArabic = true,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AppSettingsCubit, AppSettingsState>(
      builder: (context, state) {
        final settings = context.watch<AppSettingsCubit>().appSetting;
        final app_name = CacheHelper.getData2(key: 'app_name');
        if (state is AppLoadAppInfoState) {
          return SizedBox(
            height: fontSize ?? 20,
            width: fontSize ?? 20,
            // child: CircularProgressIndicator(color: color ?? primaryColor),
          );
        }

        return Text(
          "$app_name",
          style: TextStyle(
            color: color ?? primaryColor,
            fontWeight: fontWeight ?? FontWeight.bold,
            fontSize: fontSize ?? 18,
          ),
        );
      },
    );
  }
}
