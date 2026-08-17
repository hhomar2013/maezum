import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:hive/hive.dart';
import 'package:maezum/layouts/app_screen.dart';
import 'package:maezum/modules/auth/register_screen.dart';
import 'package:maezum/modules/bloc/auth_cubit.dart';
import 'package:maezum/modules/bloc/auth_state.dart';
import 'package:maezum/modules/bloc/cubit.dart';
import 'package:maezum/modules/home/widgets/my_app.dart';
import 'package:maezum/shared/components/components.dart';
import 'package:maezum/shared/components/constant.dart';
import 'package:maezum/shared/components/customInputText.dart';
import 'package:maezum/shared/network/locale/cash_helper.dart';
import 'package:maezum/shared/util/size_config.dart';
import 'package:flutter_signin_button/flutter_signin_button.dart';
import 'package:toastification/toastification.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthCubit, AuthState>(
      builder: (context, state) {
        var cubitLogin = AuthCubit.get(context);
        // return Scaffold(
        //   backgroundColor: Colors.white,
        //   body: Directionality(
        //     textDirection: TextDirection.rtl,
        //     child: SafeArea(
        //       child: SingleChildScrollView(
        //         // physics: NeverScrollableScrollPhysics(),
        //         child: Padding(
        //           padding: EdgeInsets.all(SizeConfig.defaultSize! * .4),
        //           child: Column(
        //             spacing: SizeConfig.defaultSize! * 0.4,
        //             mainAxisAlignment: MainAxisAlignment.start,
        //             children: [
        //               Image.asset("asset/images/login.png"),
        //               CustomInputText(
        //                 controller: emailController,
        //                 obscureText: false,
        //                 decoration: InputDecoration(
        //                   prefixIcon: Icon(Icons.email),
        //                   border: OutlineInputBorder(
        //                     borderRadius: BorderRadius.circular(50),
        //                   ),
        //                   labelText: "البريد الألكتروني",
        //                 ),
        //               ),
        //               BlocBuilder<AuthCubit, AuthState>(
        //                 builder: (context, state) {
        //                   var cubitLogin1 = AuthCubit.get(context);
        //                   return CustomInputText(
        //                     controller: passwordController,
        //                     obscureText: cubitLogin1.isPassword,
        //                     decoration: InputDecoration(
        //                       prefixIcon: Icon(Icons.password),
        //                       suffixIcon: IconButton(
        //                         onPressed: () {
        //                           cubitLogin1.changePasswordVisibility();
        //                         },
        //                         icon: cubitLogin1.isPassword
        //                             ? Icon(Icons.visibility_off_outlined)
        //                             : Icon(Icons.visibility),
        //                       ),
        //                       border: OutlineInputBorder(
        //                         borderRadius: BorderRadius.circular(50),
        //                       ),
        //                       labelText: "كلمة المرور",
        //                     ),
        //                   );
        //                 },
        //               ),
        //               SizedBox(
        //                 width: double.infinity,
        //                 height: 50,
        //                 child: ElevatedButton(
        //                   onPressed: state is AuthLoadingState
        //                       ? null
        //                       : () {
        //                           cubitLogin.Login(
        //                             emailController.text,
        //                             passwordController.text,
        //                             context,
        //                           ).then((onValue) {
        //                             emailController.text = '';
        //                             passwordController.text = '';
        //                           });
        //                         },
        //                   style: ButtonStyle(
        //                     backgroundColor: WidgetStatePropertyAll<Color>(
        //                       yellowColor,
        //                     ),
        //                   ),
        //                   child: state is AuthLoadingState
        //                       ? const SizedBox(
        //                           width: 24,
        //                           height: 24,
        //                           child: CircularProgressIndicator(
        //                             color: Colors.white,
        //                             strokeWidth: 2,
        //                           ),
        //                         )
        //                       : const Text(
        //                           "دخول",
        //                           style: TextStyle(
        //                             color: Colors.black,
        //                             fontSize: 15,
        //                           ),
        //                         ),
        //                 ),
        //               ),
        //               Row(
        //                 crossAxisAlignment: CrossAxisAlignment.center,
        //                 mainAxisAlignment: MainAxisAlignment.start,
        //                 children: [
        //                   Text(
        //                     'ليس لديك حساب؟',
        //                     style: TextStyle(fontSize: 17),
        //                   ),
        //                   TextButton(
        //                     onPressed: () {
        //                       navigateTo(context, RegisterScreen());
        //                     },
        //                     child: Text(
        //                       "إنشاء حساب جديد",
        //                       style: TextStyle(color: Colors.red),
        //                     ),
        //                   ),
        //                 ],
        //               ),
        //             ],
        //           ),
        //         ),
        //       ),
        //     ),
        //   ),
        // );

        return Scaffold(
          body: Stack(
            children: [
              Container(
                width: double.infinity,
                height: double.infinity,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [Colors.amber, Colors.orange.shade700],
                  ),
                ),
              ),
              Positioned(
                top: SizeConfig.defaultSize! * 2.5,
                left: 0,
                right: 0,
                bottom: 0,
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(40),
                      topRight: Radius.circular(40),
                    ),
                  ),
                  child: SingleChildScrollView(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 25,
                        vertical: 30,
                      ),
                      child: Column(
                        children: [
                          Text(
                            "أهلاً بعودتك 👋",
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: primaryColor,
                            ),
                          ),
                          const SizedBox(height: 40),
                          CustomInputText(
                            decoration: InputDecoration(
                              prefixIcon: const Icon(Icons.email_outlined),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(15),
                              ),
                              labelText: "البريد الألكتروني",
                            ),
                            controller: emailController,
                          ),
                          const SizedBox(height: 20),
                          CustomInputText(
                            obscureText: cubitLogin.isPassword,
                            decoration: InputDecoration(
                              prefixIcon: const Icon(Icons.lock_outline),
                              suffixIcon: IconButton(
                                onPressed: () {
                                  cubitLogin.changePasswordVisibility();
                                },
                                icon: Icon(
                                  cubitLogin.isPassword
                                      ? Icons.visibility_off_outlined
                                      : Icons.visibility,
                                ),
                              ),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(15),
                              ),
                              labelText: "كلمة المرور",
                            ),
                            controller: passwordController,
                          ),
                          const SizedBox(height: 30),
                          SizedBox(
                            width: double.infinity,
                            height: 50,
                            child: ElevatedButton(
                              onPressed: state is AuthLoadingState
                                  ? null
                                  : () {
                                cubitLogin.Login(
                                  emailController.text,
                                  passwordController.text,
                                  context,
                                ).then((onValue) {
                                  emailController.clear();
                                  passwordController.clear();
                                });
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: yellowColor,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(15),
                                ),
                              ),
                              child: state is AuthLoadingState
                                  ? const CircularProgressIndicator(
                                color: Colors.white,
                                strokeWidth: 2,
                              )
                                  : Text(
                                "دخول",
                                style: TextStyle(
                                  color: primaryColor,
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 20),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              TextButton(
                                onPressed: () {
                                  navigateTo(context, RegisterScreen());
                                },
                                child: Text("ليس لديك حساب ؟ إنشاء حساب جديد" , style: TextStyle(color: Colors.red,
                                    fontWeight: FontWeight.bold
                                ),),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
      listener: (BuildContext context, state) {},
    );
  }
}
