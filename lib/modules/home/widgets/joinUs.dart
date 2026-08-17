import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:maezum/modules/bloc/cubit.dart';
import 'package:maezum/modules/screens/join_us/JoinUsScreen.dart';
import 'package:maezum/shared/util/size_config.dart';
import 'package:toastification/toastification.dart';

class JoinusWidget extends StatelessWidget {
  const JoinusWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final Size size = MediaQuery.of(context).size;
    return Container(
      height: SizeConfig.defaultSize! * 3.5,
      margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(15)),
      child: InkWell(
        onTap: () {
          // toastification.show(
          //   context: context, // optional if you use ToastificationWrapper
          //   title: Text('أنضم إلينا'),
          //   autoCloseDuration: const Duration(seconds: 5),
          // );
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => BlocProvider.value(
                value: AppCubit.get(context),
                child: JoinUsScreen(),
              ),
            ),
          );
        },
        child: Stack(
          fit: StackFit.expand,
          children: [
            // صورة الخلفية
            Image.asset('asset/images/chef/1.jpg', fit: BoxFit.fill),
            // التدرج اللوني
            Container(
              clipBehavior: Clip.antiAlias,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.blue.withOpacity(0.8), Colors.transparent],
                  begin: Alignment.bottomCenter,
                  end: Alignment.topCenter,
                ),
              ),
            ),

            // النصوص
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Align(
                alignment: Alignment.bottomRight,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'أنضم إلينا',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                      textAlign: TextAlign.right,
                    ),
                    SizedBox(height: 8),
                    Text(
                      'أنضم لافضل برنامج في الشرق الاوسط للشيفات',
                      style: TextStyle(fontSize: 14, color: Colors.white),
                      textAlign: TextAlign.right,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
