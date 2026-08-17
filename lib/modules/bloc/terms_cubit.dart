import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:maezum/models/TermsModel.dart';
import 'package:maezum/shared/network/online/dio_helper.dart';

abstract class TermsState {}

class TermsInitial extends TermsState {}

class TermsLoading extends TermsState {}

class TermsLoaded extends TermsState {
  final List<TermModel> terms;
  TermsLoaded(this.terms);
}

class TermsError extends TermsState {
  final String message;
  TermsError(this.message);
}

class TermsCubit extends Cubit<TermsState> {
  TermsCubit() : super(TermsInitial());

  static TermsCubit get(context) => BlocProvider.of(context);

  void loadTermsFromResponse() async {
    emit(TermsLoading());

    try {
      final response = await DioHelper.getData(url: '/terms');

      final List list = response.data['data'];
      final List<TermModel> terms = list
          .map((e) => TermModel.fromJson(e))
          .toList();

      emit(TermsLoaded(terms));
    } catch (e) {
      emit(TermsError(e.toString()));
    }
  }
}
