import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:maezum/firebase_options.dart';
import 'package:maezum/modules/bloc/AppSettingCubit.dart';
import 'package:maezum/modules/bloc/cheef_cart_cubit.dart';
import 'package:maezum/modules/bloc/cheef_cubit.dart';
import 'package:maezum/modules/bloc/cubit.dart';
import 'package:maezum/modules/bloc/customer_cubit.dart';
import 'package:maezum/modules/bloc/onBoard_cubit.dart';
import 'package:maezum/modules/home/widgets/my_app.dart';
import 'package:maezum/modules/onBoard/widget/onBoard_screen.dart';
import 'package:maezum/modules/splash/splash_screen.dart';
import 'package:maezum/services/notification_service.dart';
import 'package:maezum/shared/blocObserver.dart';
import 'package:maezum/shared/components/constant.dart';
import 'package:maezum/shared/network/locale/cash_helper.dart';
import 'package:maezum/shared/network/online/dio_helper.dart';
import 'package:maezum/shared/util/size_config.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:toastification/toastification.dart';
// import 'firebase_options.dart';
// import 'package:google_fonts/google_fonts.dart';
import 'modules/bloc/auth_cubit.dart';
import 'package:firebase_messaging/firebase_messaging.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await CacheHelper.init();
  await NotificationService.init();

  Bloc.observer = MyBlocObserver();
  DioHelper.init();
  final prefs = await SharedPreferences.getInstance();
  final initialOnBoard = prefs.getString('onBoarding');
  final tokenCustomer = CacheHelper.getData2(key: 'token');

  runApp(
    MyApp(
      startWidget: CustomSplashScreen(
        nextWidget: (initialOnBoard == 'true' && tokenCustomer != 'false')
            ? const myAppScreen()
            : const OnboardScreen(),
      ),
    ),
  );
}

class MyApp extends StatelessWidget {
  final Widget startWidget;

  const MyApp({super.key, required this.startWidget});

  @override
  Widget build(BuildContext context) {
    SizeConfig().init(context);
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => AppSettingsCubit()..getAppInfo()),
        BlocProvider(create: (_) => AppCubit()..getHomeSection()),
        BlocProvider(create: (_) => onBoardCubit()),
        BlocProvider(create: (_) => AuthCubit()),
        BlocProvider(create: (_) => CustomerCubit()),
        BlocProvider(
          create: (_) => cheefCubit()
            ..getPaymentMethods()
            ..getCheefCart()
            ..getCheefs(),
        ),
        BlocProvider(create: (_) => CheefCartCubit()..getCart()),
      ],
      child: ToastificationWrapper(
        config: ToastificationConfig(
          maxTitleLines: 2,
          maxDescriptionLines: 6,
          marginBuilder: (context, alignment) =>
              const EdgeInsets.fromLTRB(0, 16, 0, 110),
        ),
        child: MaterialApp(
          debugShowCheckedModeBanner: false,
          home: Directionality(
            textDirection: TextDirection.rtl,
            child: startWidget,
          ),
          theme: ThemeData(
            fontFamily: 'Cairo',
            textTheme: TextTheme(
              displayLarge: TextStyle(color: primaryColor),
              displayMedium: TextStyle(color: primaryColor),
              bodyLarge: TextStyle(color: primaryColor),
              bodyMedium: TextStyle(color: primaryColor),
              titleSmall: TextStyle(color: primaryColor),
              titleMedium: TextStyle(color: primaryColor),
              labelLarge: TextStyle(color: primaryColor),
            ),
          ),
        ),
      ),
    );
  }
}
