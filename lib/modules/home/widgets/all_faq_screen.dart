import 'package:disclosure/disclosure.dart';
import 'package:flutter/material.dart';
import 'package:maezum/shared/components/constant.dart';

class AllFaqScreen extends StatelessWidget {
  final List<dynamic> faqs;
  final String title;

  const AllFaqScreen({super.key, required this.faqs, required this.title});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: Text(title, style: TextStyle(color: primaryColor)),
          centerTitle: false,
        ),
        body: ListView.builder(
          padding: const EdgeInsets.all(8),
          itemCount: faqs.length,
          itemBuilder: (context, index) {
            return Disclosure(
              key: ValueKey("all-faq-$index"),
              wrapper: (state, child) {
                return Card.outlined(
                  margin: const EdgeInsets.symmetric(vertical: 6),
                  shape: RoundedRectangleBorder(
                    side: BorderSide(
                      color: Colors.black26,
                      width: state.closed ? 1 : 2,
                    ),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: child,
                );
              },
              header: DisclosureButton(
                child: ListTile(
                  title: Text(
                    faqs[index]['question'] ?? '',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 13,
                      color: primaryColor,
                    ),
                  ),
                  trailing: const DisclosureIcon(),
                ),
              ),
              divider: const Divider(height: 1),
              child: Padding(
                padding: const EdgeInsets.all(15),
                child: Text(
                  faqs[index]['answer'] ?? '',
                  style: const TextStyle(fontSize: 12, color: Colors.black54),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
