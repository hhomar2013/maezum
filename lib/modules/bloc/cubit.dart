import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:maezum/models/home_title_model.dart';
import 'package:maezum/models/PaymentMethodsModel.dart';
import 'package:maezum/models/slidersModel.dart';
import 'package:maezum/models/vendor_story_model.dart';
import 'package:maezum/modules/bloc/states.dart';
import 'package:maezum/modules/bottomBarScreens/home_screen.dart';
import 'package:maezum/modules/bottomBarScreens/cheefs_screen.dart';
import 'package:maezum/modules/bottomBarScreens/settings_screen.dart';
import 'package:maezum/modules/market/screens/MarketProductsScreen.dart';
import 'package:maezum/shared/network/online/dio_helper.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:toastification/toastification.dart';
import 'package:url_launcher/url_launcher.dart';

import '../customer/profile/CustomerProfileScreen.dart';

class AppCubit extends Cubit<AppStates> {
  AppCubit() : super(AppInitialState());

  static AppCubit get(context) => BlocProvider.of(context);

  @override
  void emit(AppStates state) {
    if (!isClosed) super.emit(state);
  }

  int selectedIndex = 0;
  bool selectedVariantIndex = false;
  int currentIndex = 0;
  String? selectedLanguage = 'en';
  final selectedColor = Colors.blue;
  bool isDark = false;
  int? selectedCategoryId;
  Map<String, dynamic> selectedOptions = {};
  int? openedFaqIndex;

  void toggleFaq(int index) {
    openedFaqIndex = openedFaqIndex == index ? null : index;
    emit(FaqToggledState());
  }

  void selectOption(String attributeName, String optionName) {
    selectedOptions[attributeName] = optionName;
    emit(ProductVariationSelectedState());
  }

  void AppChangeSelectedVariantIndex() {
    selectedVariantIndex = !selectedVariantIndex;
    emit(AppChangeSelectedVariantIndexState());
  }

  void changeSelectedCategory(int? id) {
    selectedCategoryId = id;
    emit(ChangeCategoryState());
    getProducts(id ?? 0);
  }

  void changeBottomNavBar(int index) {
    currentIndex = index;
    emit(AppChangeBottomNavBarState());
  }

  void changeListItem(int index) {
    selectedIndex = index;
    emit(AppChangeListItem());
  }

  List<Image> imageList = [
    Image(image: AssetImage('asset/images/1.jpg'), fit: BoxFit.fill),
    Image(image: AssetImage('asset/images/5.png'), fit: BoxFit.fill),
    Image(image: AssetImage('asset/images/3.png'), fit: BoxFit.fill),
    Image(image: AssetImage('asset/images/4.png'), fit: BoxFit.fill),
  ];
  List<IconData> iconList = [
    Icons.home,
    Icons.search,
    Icons.sell,
    Icons.person,
    Icons.settings,
  ];
  List textBar = ["Mahgoub Shop", 'بحث', 'تسوق', 'الملف الشخصي', 'الإعدادات'];
  List<Widget> screens = [
    HomeScreen(),
    CheefsScreen(),
    // OffersScreen(),
    MarketProductsScreen(),
    CustomerProfileScreen(),
    // ProfileScreen(),
    SettingsScreen(),
  ];

  final List<Map<String, dynamic>> categories = [
    {'icon': Icons.fastfood, 'label': 'Burger'},
    {'icon': Icons.local_pizza, 'label': 'Pizza'},
    {'icon': Icons.lunch_dining, 'label': 'Sandwich'},
  ];

  List<dynamic> Categories_list = [];
  Future<void> getCategories() async {
    emit(AppLoadCategories());
    try {
      final value = await DioHelper.getData(url: '/categories');
      Categories_list = value.data['data'];
      emit(AppGetCategories());
    } catch (error) {
      emit(AppErrorCategories(error.toString()));
    }
  }

  List<dynamic> products = [];
  Future<void> getProducts(int categoryId) async {
    emit(AppLoadProductState());
    products = [];
    try {
      final value = categoryId != 0
          ? await DioHelper.getData(url: '/products/show/$categoryId')
          : await DioHelper.getData(url: '/products');
      products = value.data['data'];
      emit(AppGetProductsState());
    } catch (error) {
      debugPrint('Products error: $error');
      emit(AppErrorProductsState(error.toString()));
    }
  }

  void changeAppMode(bool isDark) {
    this.isDark = isDark;
    emit(AppChangeAppModeState());
  }

  void changeLanguage(String lang) {
    selectedLanguage = lang;
    emit(AppChangeAppLanguageState());
  }

  void getLanguage(String lang) {
    selectedLanguage = lang;
    emit(AppChangeAppDirectionState());
  }

  Future<void> loadSavedLanguage() async {
    final prefs = await SharedPreferences.getInstance();
    final savedLanguage = prefs.getString('lang') ?? 'en';
    selectedLanguage = savedLanguage;
    emit(LanguageChanged(savedLanguage));
  }

  List<dynamic> storesList = [];
  Future<void> getStores() async {
    storesList = [];
    emit(AppLoadStoresStatus());
    try {
      final value = await DioHelper.getData(url: '/stores');
      storesList = value.data['data'];
      emit(AppGetStoresStatus());
    } catch (error) {
      emit(AppErrorStoresStatus(error.toString()));
    }
  }

  List<dynamic> vendors = [];
  Future<void> getVendors() async {
    vendors = [];
    emit(AppLoadVendorsState());
    try {
      final value = await DioHelper.getData(url: '/vendors');
      vendors = value.data['data'];
      emit(AppGetVendorsState());
    } catch (error) {
      debugPrint('Vendors: $error');
      emit(AppErrorVendorsState(error.toString()));
    }
  }

  List<dynamic> tips = [];
  List<dynamic> supTips = [];

  Future<void> getTips() async {
    supTips = [];
    tips = [];
    emit(tipsLoadState());
    try {
      final value = await DioHelper.getData(url: '/tips');
      tips = value.data['data'];
      emit(tipsGetState());
    } catch (error) {
      debugPrint('Tips error: $error');
      emit(TipsErrorState(error.toString()));
    }
  }

  String getValidImageUrl(String? url) {
    if (url != null && url.isNotEmpty && url.startsWith('http')) {
      return url;
    }
    return 'https://placehold.co/150';
  }

  List<dynamic> offers = [];

  Future<void> getOffers() async {
    offers = [];
    emit(AppLoadOffersState());
    try {
      final value = await DioHelper.getData(url: '/offers');
      offers = value.data['data'];
      emit(AppGetOffersState());
    } catch (error) {
      debugPrint('error offers $error');
      emit(AppErrorOffersState(error.toString()));
    }
  }

  List<dynamic> faqs = [];

  Future<void> getFaqs() async {
    faqs = [];
    emit(AppLoadFaqsState());
    try {
      final value = await DioHelper.getData(url: '/faq');
      faqs = value.data['data'];
      emit(AppGetFaqsState());
    } catch (error) {
      emit(AppErrorFaqsState(error.toString()));
    }
  }

  double calculateTotalPrice(double basePrice, List variations) {
    double total = basePrice;

    for (final variant in variations) {
      final attrName = variant['attribute']?['name']?['ar'];
      if (attrName == null) continue;
      final selectedName = selectedOptions[attrName];

      if (selectedName != null) {
        final dynamic rawOptions = variant['options'];
        final List options =
        rawOptions is String ? jsonDecode(rawOptions) : (rawOptions ?? []);

        final selectedOption = options.firstWhere(
              (option) => option['name']?['ar'] == selectedName,
          orElse: () => null,
        );

        if (selectedOption != null) {
          total += double.tryParse(selectedOption['price'].toString()) ?? 0.0;
        }
      }
    }

    return total;
  }

  Future<void> reservation(
      String name,
      String phone,
      String email,
      String address,
      String info,
      BuildContext context,
      ) async {
    emit(LoadReservationsStatus());
    try {
      final value = await DioHelper.postData(
        url: "/reservations",
        data: {
          'name': name,
          'phone': phone,
          'email': email,
          'address': address,
          'info': info,
        },
      );

      if (value.data['status'] == 'success') {
        emit(ReservationSavedStatus());
        if (context.mounted) {
          toastification.show(
            context: context,
            title: const Text(
              "تم إرسال طلبك بنجاح ✔️ سوف يتم التواصل معك من قبل الإدارة .",
            ),
            autoCloseDuration: const Duration(seconds: 5),
          );
        }
      } else {
        emit(ReservationErrorStatus(
          value.data['message']?.toString() ?? 'فشل إرسال الطلب',
        ));
      }
    } catch (error) {
      emit(ReservationErrorStatus(error.toString()));
    }
  }

  String? whatsappNumber;
  String defaultMessage = "هل يمكنني معرفه المزيد عنكم ؟";

  Future<void> fetchWhatsAppNumber() async {
    emit(WhatsAppLoading());
    try {
      final value = await DioHelper.getData2(url: '/settings');
      final phone = value.data['data']?['phone']?.toString();
      if (phone == null || phone.isEmpty) {
        emit(WhatsAppError("رقم الواتساب غير متوفر"));
        return;
      }
      whatsappNumber = phone;
      emit(WhatsAppLoaded(phoneNumber: phone, message: defaultMessage));
    } catch (e) {
      emit(WhatsAppError("خطأ في جلب رقم الواتساب: $e"));
    }
  }

  Future<void> openWhatsApp() async {
    if (whatsappNumber == null || whatsappNumber!.isEmpty) {
      emit(WhatsAppError("الرقم غير متاح"));
      return;
    }

    final cleanNumber = whatsappNumber!.replaceAll(RegExp(r'[^0-9]'), '');
    final Uri url = Uri.parse(
      "https://wa.me/$cleanNumber?text=${Uri.encodeComponent(defaultMessage)}",
    );

    try {
      final opened = await launchUrl(url, mode: LaunchMode.externalApplication);
      if (!opened) emit(WhatsAppError("تعذر فتح واتساب"));
    } catch (_) {
      emit(WhatsAppError("تعذر فتح واتساب"));
    }
  }

  List<SlidersModel> slidersList = [];
  List<HomeTitleModel> tipTile = [];
  List<dynamic> mainTip = [];
  List<HomeTitleModel> storeTitle = [];
  List<dynamic> stores = [];
  List<HomeTitleModel> vendorsTitle = [];
  List<HomeTitleModel> faqTitle = [];
  List<dynamic> faq = [];
  List<dynamic> allFaqs = [];
  List<HomeTitleModel> paymentMethodsTitle = [];
  List<PaymentMethodsModel> paymentMethods = [];
  List<VendorStory> vendorSotry = [];

  Future<void> getHomeSection() async {
    emit(AppLoadingState());
    try {
      final value = await DioHelper.getData(url: "/home-page-sections");
      final data = value.data['data'];

      List listOf(String key, [String? field]) {
        final node = field == null ? data[key] : (data[key] as Map?)?[field];
        return node is List ? node : [];
      }

      final List vendorStoryJson = listOf('vendorStatus');
      final List slidersJson = listOf('sliders');
      final List tipJson = listOf('tips', 'tip_title');
      final List mainTipJson = listOf('tips', 'tips');
      final List storesTitleJson = listOf('stores', 'store_title');
      final List storesJson = listOf('stores', 'stores');
      final List vendorsTitleJson = listOf('vendors', 'vendors_title');
      final List vendorsJson = listOf('vendors', 'vendors');
      final List faqTitleJson = listOf('faq', 'faq_title');
      final List faqJson = listOf('faq', 'faqs');
      final List allFaqJson = listOf('all_faq', 'all_faqs');
      final List paymentMethodsTitleJson =
      listOf('paymentMethods', 'payment_methods_title');
      final List paymentMethodsJson = listOf('paymentMethods', 'paymentMethods');

      slidersList = slidersJson.map((e) => SlidersModel.fromJson(e)).toList();
      tipTile = tipJson.map((e) => HomeTitleModel.fromJson(e)).toList();
      storeTitle =
          storesTitleJson.map((e) => HomeTitleModel.fromJson(e)).toList();
      mainTip = mainTipJson;
      stores = storesJson;
      vendorsTitle =
          vendorsTitleJson.map((e) => HomeTitleModel.fromJson(e)).toList();
      vendors = vendorsJson;
      faqTitle = faqTitleJson.map((e) => HomeTitleModel.fromJson(e)).toList();
      faq = faqJson;
      allFaqs = allFaqJson;
      paymentMethodsTitle = paymentMethodsTitleJson
          .map((e) => HomeTitleModel.fromJson(e))
          .toList();
      paymentMethods = paymentMethodsJson
          .map((e) => PaymentMethodsModel.fromJson(e))
          .toList();
      vendorSotry =
          vendorStoryJson.map((e) => VendorStory.fromJson(e)).toList();

      emit(AppLoadedState());
    } catch (error) {
      debugPrint('Home section error: $error');
      emit(HomeAppErrorState(error.toString()));
    }
  }
}
