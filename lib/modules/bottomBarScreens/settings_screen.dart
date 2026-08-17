import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:maezum/modules/bloc/cubit.dart';
import 'package:maezum/modules/screens/join_us/JoinUsScreen.dart';
import 'package:maezum/modules/settings/call_us.dart';
import 'package:maezum/modules/settings/terms.dart';
import 'package:maezum/shared/components/constant.dart';
import 'package:maezum/shared/network/locale/cash_helper.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final app_name = CacheHelper.getData2(key: 'app_name');
    return Scaffold(
      appBar: AppBar(
        title: Text("المزيد", style: TextStyle(color: primaryColor)),
      ),
      body: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          children: [
            _settingsItem(icon: Icons.home, title: app_name, onTap: () {}),
            _settingsItem(
              icon: Icons.person_add,
              title: "إنصم الينا",
              onTap: () {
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
            ),
            _settingsItem(
              icon: Icons.call,
              title: "أتصل بنا",
              onTap: () {
                navigateTo(context, CallUsScreen());
              },
            ),
            _settingsItem(
              icon: Icons.policy_sharp,
              title: "الشروط و السياسات",
              onTap: () {
                navigateTo(context, TermsScreen());
              },
            ),
          ],
        ),
      ),
    );
  }

  /// ================= Item Widget =================
  Widget _settingsItem({
    IconData? icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            radius: 18,
            backgroundColor: primaryColor,
            child: Icon(icon, size: 20, color: Colors.white),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: Colors.black54,
                  ),
                ),
                SizedBox(height: 40),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
