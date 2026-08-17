import 'package:flutter/material.dart';
import 'package:maezum/shared/network/locale/cash_helper.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../shared/components/constant.dart';

class CallUsScreen extends StatelessWidget {
  const CallUsScreen({super.key});

  Future<void> _launchUrl(String url) async {
    final uri = Uri.parse(url);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      try {} catch (e) {
        throw 'Could not launch $url';
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final app_name = CacheHelper.getData2(key: 'app_name');
    final app_phone = CacheHelper.getData2(key: 'app_phone');
    final app_email = CacheHelper.getData2(key: 'app_email');
    final app_address = CacheHelper.getData2(key: 'app_address');
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: Text('أتصل بنا', style: TextStyle(color: primaryColor)),
          centerTitle: false,
        ),
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Icon(Icons.support_agent, size: 90, color: primaryColor),
              const SizedBox(height: 10),
              Text(
                "${app_name} - نحن هنا لخدمتكم على مدار الساعه  ",
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 30),

              _contactItem(
                icon: Icons.phone,
                title: 'الهاتف',
                subtitle: app_phone,
                onTap: () => _launchUrl('tel:$app_phone'),
              ),

              _contactItem(
                icon: PhosphorIconsLight.whatsappLogo,
                title: 'واتساب',
                subtitle: app_phone,
                onTap: () => _launchUrl('https://wa.me/$app_phone'),
              ),

              _contactItem(
                icon: Icons.email,
                title: 'البريد الإلكتروني',
                subtitle: app_email,
                onTap: () => _launchUrl('mailto:$app_email'),
              ),

              _contactItem(
                icon: Icons.location_on,
                title: 'العنوان',
                subtitle: app_address,
                onTap: () =>
                    _launchUrl('https://maps.google.com/?q=$app_address'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _contactItem({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        leading: Icon(icon, color: primaryColor),
        title: Text(title),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: onTap,
      ),
    );
  }
}
