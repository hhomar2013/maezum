import 'package:disclosure/disclosure.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:maezum/models/home_title_model.dart';
import 'package:maezum/modules/bloc/states.dart';
import 'package:maezum/modules/home/widgets/all_faq_screen.dart';
import 'package:maezum/modules/widgets/SctionTitle.dart';
import 'package:maezum/shared/util/size_config.dart';

class FaqWidget extends StatelessWidget {
  final List<dynamic> faqs;
  final List<HomeTitleModel> title;
  final List<dynamic> allFaqs;
  const FaqWidget(this.faqs, this.title, this.allFaqs, {super.key});

  @override
  Widget build(BuildContext context) {
    final sectionTitle = title.isNotEmpty ? title.first.nameAr : '';
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: <Widget>[
          SectionTitleScreen(title: sectionTitle),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: ListView.builder(
              itemCount: faqs.length,
              shrinkWrap: true, // مهم علشان ياخد بس المساحة اللي محتاجها
              physics:
                  const NeverScrollableScrollPhysics(), // يمنع التمرير الداخلي
              itemBuilder: (context, index) {
                return Disclosure(
                  key: ValueKey("inddisclosureex-$index"),
                  wrapper: (state, child) {
                    return Card.outlined(
                      clipBehavior: Clip.antiAlias,
                      margin: const EdgeInsets.symmetric(vertical: 4.0),
                      shape: RoundedRectangleBorder(
                        side: BorderSide(
                          color: Colors.black26,
                          width: state.closed ? 1 : 2,
                        ),
                        borderRadius: BorderRadius.circular(8.0),
                      ),
                      child: child,
                    );
                  },
                  header: DisclosureButton(
                    child: ListTile(
                      title: Text(
                        faqs[index]['question'] ?? 'No question',
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 11,
                          color: Colors.blueAccent,
                        ),
                      ),
                      trailing: const DisclosureIcon(),
                    ),
                  ),
                  divider: const Divider(height: 1),
                  child: Padding(
                    padding: const EdgeInsets.all(15),
                    child: Text(
                      faqs[index]['answer'] ?? 'No answer available',
                      style: const TextStyle(
                        color: Colors.black54,
                        fontSize: 10,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          // هنا تقدر تضيف أي عناصر تانية تحت الـ FAQ
          const SizedBox(height: 20),
          TextButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      AllFaqScreen(title: "الأسئله الشائعه", faqs: allFaqs),
                ),
              );
            },
            child: const Text(
              "عرض كل الأسئلة",
              style: TextStyle(color: Colors.blue, fontSize: 12),
            ),
          ),
        ],
      ),
    );
  }
}
