import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:maezum/firebase_options.dart';
import 'package:maezum/modules/auth/login_screen.dart';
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
import 'modules/bloc/auth_cubit.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Future.wait<dynamic>([
    Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform),
    CacheHelper.init(),
  ]);

  await NotificationService.init();

  Bloc.observer = MyBlocObserver();
  DioHelper.init();

  final Widget nextScreen = _resolveStartScreen();

  runApp(MyApp(startWidget: CustomSplashScreen(nextWidget: nextScreen)));
}

/// تحديد الشاشة التالية بعد الـ Splash بوضوح وأمان
Widget _resolveStartScreen() {
  final String? onBoarding = CacheHelper.getData2(key: 'onBoarding');
  final String? token = CacheHelper.getData2(key: 'token');

  final bool hasSeenOnBoarding = onBoarding == 'true';
  final bool isLoggedIn = token != null && token.isNotEmpty && token != 'false';

  if (!hasSeenOnBoarding) {
    return const OnboardScreen();
  }
  if (isLoggedIn) {
    return const myAppScreen();
  }
  return const LoginScreen();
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
