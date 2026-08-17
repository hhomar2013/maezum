import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:maezum/modules/auth/login_screen.dart';
import 'package:maezum/modules/bloc/auth_cubit.dart';
import 'package:maezum/modules/bloc/cubit.dart';
import 'package:maezum/modules/bloc/onBoard_cubit.dart';
import 'package:maezum/modules/bloc/states.dart';
import 'package:maezum/shared/components/AppTitleWidget.dart';
import 'package:maezum/shared/components/constant.dart';
import 'package:maezum/shared/network/locale/cash_helper.dart';
import 'package:maezum/shared/util/size_config.dart';
import 'package:toastification/toastification.dart';

class OnboardScreen extends StatelessWidget {
  const OnboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<onBoardCubit, onBoardStates>(
      builder: (context, state) {
        var cubit = onBoardCubit.get(context);
        return Directionality(
          textDirection: TextDirection.rtl,
          child: Scaffold(
            backgroundColor: HexColor('#EB9414'),
            appBar: AppBar(backgroundColor: Colors.transparent),
            body: Stack(
              clipBehavior: Clip.antiAlias,
              alignment: Alignment.topRight,
              children: [
                Padding(
                  padding: const EdgeInsets.all(defualtPadding * 2),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Expanded(
                        flex: 2,
                        child: Image.asset('asset/images/cheef_cap.png'),
                      ),
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.all(20),
                          child: AppTitleWidget(
                            fontSize: 30,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ),
                      SizedBox(
                        height: 50,
                        width: SizeConfig.defaultSize! * 3,
                        child: ElevatedButton(
                          onPressed: () {
                            cubit.startObBoarding();
                            navigateTo(
                              context,
                              BlocProvider<AuthCubit>(
                                create: (context) => AuthCubit(),
                                child: LoginScreen(),
                              ),
                            );
                          },
                          child: Text(
                            'ابدأ الآن ️👌',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
      listener: (BuildContext context, state) {
        final tokenAuth = CacheHelper.getData2(key: 'token');
        if (tokenAuth == 'true') {
          navigateTo(
            context,
            BlocProvider<AuthCubit>(
              create: (context) => AuthCubit(),
              child: LoginScreen(),
            ),
          );
        }
      },
    );
  }
}
