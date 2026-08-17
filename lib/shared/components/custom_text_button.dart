import 'package:flutter/material.dart';

class CustomTextButton extends StatelessWidget {

  const CustomTextButton({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 50,
      width: double.maxFinite,
      child: TextButton(
        onPressed: () {

        },
        style: TextButton.styleFrom(
          backgroundColor: Colors.green,
          foregroundColor: Colors.white,
          elevation: 2,
          padding: EdgeInsets.symmetric(
            horizontal: 20,
            vertical: 12,
          ),
          shape: RoundedRectangleBorder(
            borderRadius:
            BorderRadius.circular(20),
          ),
        ),
        child: Center(
          child: Text("أطلب الاُن" ,style: TextStyle(
            fontWeight: FontWeight.bold,
          ),),
        ),
      ),
    );
  }
}
