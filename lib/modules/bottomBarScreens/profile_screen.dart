import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(child: Center(child:
    ListView(
      children: <Widget>[
        const Card(
          child: ListTile(
            title: Text('شراء الحليب'),
          ),
        ),
        Card(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: const ListTile(
            title: Text('تنظيف السيارة'),
          ),
        ),
        const Card(
          color: Colors.blue,

          child: ListTile(
            title: Text('تسجيل الدخول على الفيسبوك'),
          ),
        ),
        const Card(
          child: ListTile(
            leading: CircleAvatar(
              child: Icon(Icons.mail),
            ),
            title: Text('إرسال بريد إلكتروني للزملاء'),
          ),
        ),
      ],
    ),));
  }
}
