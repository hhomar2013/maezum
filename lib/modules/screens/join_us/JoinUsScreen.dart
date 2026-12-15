import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:maezum/modules/bloc/cubit.dart';
import 'package:maezum/modules/bloc/states.dart';
import 'package:maezum/shared/components/constant.dart';
import 'package:maezum/shared/components/customInputText.dart';
import 'package:maezum/shared/util/size_config.dart';

class JoinUsScreen extends StatelessWidget {
  const JoinUsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AppCubit, AppStates>(
      builder: (context, state) {
        var cubit = AppCubit.get(context);
        return Directionality(
          textDirection: TextDirection.rtl,
          child: Scaffold(
            appBar: AppBar(
              backgroundColor: Colors.white,
              shadowColor: primaryColor,
              title: Center(
                child: const Text(
                  "إنضم إلينا",
                  style: TextStyle(color: Colors.blue),
                ),
              ),
            ),
            backgroundColor: Colors.white,
            body: SafeArea(
              child: LayoutBuilder(
                builder: (context, constraints) {
                  return SingleChildScrollView(
                    child: ConstrainedBox(
                      constraints: BoxConstraints(
                        minHeight: constraints.maxHeight,
                      ),
                      child: IntrinsicHeight(
                        child: Padding(
                          padding: const EdgeInsets.all(20),
                          child: Form(
                            // autovalidateMode: AutovalidateMode.onUserInteraction,
                            key: formKey,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Card(
                                  clipBehavior: Clip.antiAliasWithSaveLayer,
                                  child: Image.asset(
                                    "asset/images/5499393.jpg",
                                    height: SizeConfig.defaultSize! * 2,
                                    width: SizeConfig.defaultSize! * 2,
                                  ),
                                ),
                                SizedBox(height: 16),
                                CustomInputText(
                                  controller: vendor_name_controller,
                                  obscureText: false,
                                  decoration: InputDecoration(
                                    prefixIcon: Icon(Icons.badge_outlined),
                                    border: UnderlineInputBorder(
                                      borderRadius: BorderRadius.circular(50),
                                    ),
                                    labelText: "الأسم بالكامل",
                                  ),
                                  validator: (value) {
                                    if (value == null || value.isEmpty) {
                                      return 'الرجاء إدخال الاسم';
                                    }
                                    return null;
                                  },
                                ),
                                SizedBox(height: 16),
                                CustomInputText(
                                  controller: phone_controller,
                                  obscureText: false,
                                  decoration: InputDecoration(
                                    prefixIcon: Icon(
                                      Icons.local_phone_outlined,
                                    ),
                                    border: UnderlineInputBorder(
                                      borderRadius: BorderRadius.circular(50),
                                    ),
                                    labelText: "الجوال",
                                  ),
                                  validator: (value) {
                                    if (value == null || value.isEmpty) {
                                      return 'الرجاء إدخال رقم الجوال';
                                    } else if (!RegExp(
                                      r'^[0-9]{10,}$',
                                    ).hasMatch(value)) {
                                      return 'رقم الجوال غير صالح';
                                    }
                                    return null;
                                  },
                                ),
                                SizedBox(height: 16),
                                CustomInputText(
                                  controller: vendor_email_controller,
                                  keyboardType: TextInputType.emailAddress,
                                  obscureText: false,
                                  decoration: InputDecoration(
                                    prefixIcon: Icon(Icons.email_outlined),
                                    border: UnderlineInputBorder(
                                      borderRadius: BorderRadius.circular(50),
                                    ),
                                    labelText: "البريد الإلكتروني",
                                  ),
                                  validator: (value) {
                                    if (value == null || value.isEmpty) {
                                      return 'برجاء إدخال البريد الإلكتروني';
                                    }
                                    return null;
                                  },
                                ),
                                SizedBox(height: 16),
                                CustomInputText(
                                  controller: address_controller,
                                  obscureText: false,
                                  decoration: InputDecoration(
                                    prefixIcon: Icon(
                                      Icons.location_on_outlined,
                                    ),
                                    border: UnderlineInputBorder(
                                      borderRadius: BorderRadius.circular(50),
                                    ),
                                    labelText: "العنوان",
                                  ),
                                  validator: (value) {
                                    if (value == null || value.isEmpty) {
                                      return 'برجاء إدخال العنوان';
                                    }
                                    return null;
                                  },
                                ),
                                SizedBox(height: 16),
                                CustomInputText(
                                  controller: info_controller,
                                  obscureText: false,
                                  decoration: InputDecoration(
                                    prefixIcon: Icon(Icons.info_outline),
                                    border: UnderlineInputBorder(
                                      borderRadius: BorderRadius.circular(50),
                                    ),
                                    labelText: "نبذه مختصره عنك",
                                  ),
                                  validator: (value) {
                                    if (value == null || value.isEmpty) {
                                      return 'برجاء إدخال نبذه مختصره عنك';
                                    }
                                    return null;
                                  },
                                ),
                                Spacer(), // مهم علشان يزق الزر للأسفل
                                SizedBox(height: 20),
                                SizedBox(
                                  width: double.infinity,
                                  height: 50,
                                  child: ElevatedButton(
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: primaryColor,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(25),
                                      ),
                                    ),
                                    onPressed: () {
                                      if (formKey.currentState!.validate()) {
                                        cubit.reservation(
                                          vendor_name_controller.text,
                                          phone_controller.text,
                                          vendor_email_controller.text,
                                          address_controller.text,
                                          info_controller.text,
                                          context,
                                        );
                                        vendor_name_controller.text = '';
                                        vendor_email_controller.text = "";
                                        info_controller.text = '';
                                        phone_controller.text = '';
                                        address_controller.text = '';
                                      }
                                    },
                                    child: Text(
                                      "إنضم الآن",
                                      style: TextStyle(
                                        fontSize: 18,
                                        color: Colors.white,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        );
      },
      listener: (context, state) {},
    );
  }
}
