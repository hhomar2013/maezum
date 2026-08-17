import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:maezum/models/TermsModel.dart';
import 'package:maezum/modules/bloc/terms_cubit.dart';
import 'package:maezum/shared/components/constant.dart';

class TermsScreen extends StatelessWidget {
  const TermsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => TermsCubit()..loadTermsFromResponse(),
      child: Directionality(
        textDirection: TextDirection.rtl,
        child: Scaffold(
          appBar: AppBar(
            title: Text(
              'الشروط والسياسات',
              style: TextStyle(color: primaryColor),
            ),
            centerTitle: false,
          ),
          body: BlocBuilder<TermsCubit, TermsState>(
            builder: (context, state) {
              if (state is TermsLoading) {
                return const Center(child: CircularProgressIndicator());
              }

              if (state is TermsLoaded) {
                return ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: state.terms.length,
                  itemBuilder: (context, index) {
                    final TermModel term = state.terms[index];

                    return Card(
                      margin: const EdgeInsets.only(bottom: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: ExpansionTile(
                        title: Text(
                          term.title,
                          style: TextStyle(
                            color: primaryColor,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(16),
                            child: Text(
                              term.content,
                              style: const TextStyle(
                                height: 1.6,
                                color: Colors.black54,
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                );
              }

              if (state is TermsError) {
                return Center(
                  child: Text(
                    'حدث خطأ: ${state.message}',
                    textAlign: TextAlign.center,
                  ),
                );
              }

              return const SizedBox();
            },
          ),
        ),
      ),
    );
  }
}
