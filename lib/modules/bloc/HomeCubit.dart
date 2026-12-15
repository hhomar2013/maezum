import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:maezum/models/home_title_model.dart';
import 'package:maezum/models/MainTipModel.dart';
import 'package:maezum/models/PaymentMethodsModel.dart';
import 'package:maezum/models/slidersModel.dart';
import 'package:maezum/modules/bloc/HomeStates.dart';
import 'package:maezum/shared/network/online/dio_helper.dart';

class HomeCubit extends Cubit<HomeStates> {
  HomeCubit() : super(HomeInitialState());

  static HomeCubit get(context) => BlocProvider.of(context);
  List<SlidersModel> slidersList = [];
  List<HomeTitleModel> tipTile = [];
  List<dynamic> mainTip = [];
  List<HomeTitleModel> storeTitle = [];
  List<dynamic> stores = [];
  List<HomeTitleModel> vendorsTitle = [];
  List<dynamic> vendors = [];
  List<HomeTitleModel> faqTitle = [];
  List<dynamic> faq = [];
  List<HomeTitleModel> paymentMethodsTitle = [];
  List<PaymentMethodsModel> paymentMethods = [];

  Future<void> getHomePage() async {
    emit(HomeAppLoadingState());
    // try {
      final value = await DioHelper.getData(url: "/home-page-sections");
      final List slidersJson = value.data['data']['sliders'];
      final List tipJson = value.data['data']['tips']['tip_title'];
      final List mainTipJson = value.data['data']['tips']['tips'];
      final List storesTitleJson = value.data['data']['stores']['store_title'];
      final List storesJson = value.data['data']['stores']['stores'];
      final List vendorsTitleJson =
          value.data['data']['vendors']['vendors_title'];
      final List vendorsJson = value.data['data']['vendors']['vendors'];
      final List faqTitleJson = value.data['data']['faq']['faq_title'];
      final List faqJson = value.data['data']['faq']['faqs'];
      final List paymentMethodsTitleJson =
          value.data['data']['paymentMethods']['payment_methods_title'];
      final List paymentMethodsJson =
          value.data['data']['paymentMethods']['paymentMethods'];
      slidersList = slidersJson
          .map((e) => SlidersModel.fromJson(e))
          .where((s) => s.isActive && s.image.isNotEmpty)
          .toList();
      tipTile = tipJson.map((e) => HomeTitleModel.fromJson(e)).toList();
      storeTitle = storesTitleJson
          .map((e) => HomeTitleModel.fromJson(e))
          .toList();
      mainTip = mainTipJson;
      stores = storesJson;
      vendorsTitle = vendorsTitleJson
          .map((e) => HomeTitleModel.fromJson(e))
          .toList();
      vendors = vendorsJson;
      faqTitle = faqTitleJson.map((e) => HomeTitleModel.fromJson(e)).toList();
      faq = faqJson;
      paymentMethodsTitle = paymentMethodsTitleJson
          .map((e) => HomeTitleModel.fromJson(e))
          .toList();
      paymentMethods = paymentMethodsJson
          .map((e) => PaymentMethodsModel.fromJson(e))
          .toList();
      emit(HomeAppLoadedState());
    // } catch (error) {
    //   print("${error.toString()}");
    //   emit(HomeAppErrorState(error.toString()));
    // }

    print("home sections : ${value.data}");
  }
}

