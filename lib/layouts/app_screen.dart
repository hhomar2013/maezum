import 'package:conditional_builder_null_safety/example/example.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:maezum/modules/auth/login_screen.dart';
import 'package:maezum/modules/bloc/AppSettingCubit.dart';
import 'package:maezum/modules/bloc/auth_cubit.dart';
import 'package:maezum/modules/bloc/cheef_cubit.dart';
import 'package:maezum/modules/bloc/customer_cubit.dart';
import 'package:maezum/modules/bloc/onBoard_cubit.dart';
import 'package:maezum/modules/home/widgets/my_app.dart';
import 'package:maezum/modules/bloc/cubit.dart';
import 'package:maezum/modules/bloc/states.dart';
import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:maezum/modules/localtion/cubit/location_cubit.dart';
import 'package:maezum/modules/localtion/widget/location_screen.dart';
import 'package:maezum/shared/components/constant.dart';
import 'package:maezum/shared/network/locale/cash_helper.dart';
import 'package:salomon_bottom_bar/salomon_bottom_bar.dart';

class AppScreen extends StatelessWidget {
  const AppScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return myAppScreen();
  }
}
