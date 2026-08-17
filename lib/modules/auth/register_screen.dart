import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:toastification/toastification.dart';

import '../../layouts/app_screen.dart';
import '../../shared/components/constant.dart';
import '../../shared/components/customInputText.dart';
import '../../shared/util/size_config.dart';
import '../bloc/auth_cubit.dart';
import '../bloc/auth_state.dart';
import '../bloc/cubit.dart';

class RegisterScreen extends StatelessWidget {

  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthCubit, AuthState>(
      builder: (context, state) {
        var cubitLogin = AuthCubit.get(context);
        return Scaffold(
          backgroundColor: Colors.white,
          body: Directionality(
            textDirection: TextDirection.rtl,
            child: SafeArea(
              child: SingleChildScrollView(
                // physics: NeverScrollableScrollPhysics(),
                child: Padding(
                  padding: EdgeInsets.all(SizeConfig.defaultSize! * .4),
                  child: Column(
                    spacing: SizeConfig.defaultSize! * 0.4,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Text("حساب جديد",
                        style: TextStyle(color: primaryColor, fontSize: 30),),
                      Divider(),
                      Image.asset(
                        "asset/images/sign-in.png", width: double.maxFinite,
                        height: 150,),
                      CustomInputText(
                        controller: registerNameController,
                        obscureText: false,
                        decoration: InputDecoration(
                          prefixIcon: Icon(Icons.person),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(50),
                          ),
                          labelText: "الأسم بالكامل",
                        ),
                      ),
                      CustomInputText(
                        controller: registerPhoneController,
                        obscureText: false,
                        decoration: InputDecoration(
                          prefixIcon: Icon(Icons.phone),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(50),
                          ),
                          labelText: "رقم الجوال",
                        ),
                      ),
                      CustomInputText(
                        controller: registerAddressController,
                        obscureText: false,
                        decoration: InputDecoration(
                          prefixIcon: Icon(Icons.home_filled),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(50),
                          ),
                          labelText: "العنوان تفصيلي",
                        ),
                      ),
                      CustomInputText(
                        controller: emailController,
                        obscureText: false,
                        decoration: InputDecoration(
                          prefixIcon: Icon(Icons.email),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(50),
                          ),
                          labelText: "البريد الألكتروني",
                        ),
                      ),

                      BlocBuilder<AuthCubit, AuthState>(
                        builder: (context, state) {
                          var cubitLogin1 = AuthCubit.get(context);
                          return CustomInputText(
                            controller: passwordController,
                            obscureText: cubitLogin1.isPassword,
                            decoration: InputDecoration(
                              prefixIcon: Icon(Icons.password),
                              suffixIcon: IconButton(
                                onPressed: () {
                                  cubitLogin1.changePasswordVisibility();
                                },
                                icon: cubitLogin1.isPassword ? Icon(
                                    Icons.visibility_off_outlined) : Icon(
                                    Icons.visibility),
                              ),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(50),
                              ),
                              labelText: "كلمة المرور",
                            ),
                          );
                        },
                      ),
                      ElevatedButton.icon(
                        icon: Icon(Icons.login_outlined),
                        onPressed: () {
                          cubitLogin.register(context, email: emailController.text,
                              password: passwordController.text,
                              phone: registerPhoneController.text,
                              address: registerAddressController.text,
                              name: registerNameController.text);

                        },
                        label: Container(
                          width: double.maxFinite,
                          child: Center(
                            child: Text(
                              "تسجيل",
                              style: TextStyle(
                                  color: Colors.white, fontSize: 15),
                            ),
                          ),
                        ),
                        style: ButtonStyle(
                          backgroundColor: WidgetStatePropertyAll<Color>(
                            yellowColor,
                          ),
                        ),
                      ),


                      // Text("${token}")
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
      listener: (context, state) {},
    );
  }
}
