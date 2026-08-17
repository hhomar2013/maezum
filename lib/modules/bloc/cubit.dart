import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:maezum/models/HomeTitleModel.dart';
import 'package:maezum/models/PaymentMethodsModel.dart';
import 'package:maezum/models/slidersModel.dart';
import 'package:maezum/models/vendor_story_model.dart';
import 'package:maezum/modules/bloc/states.dart';
import 'package:maezum/modules/bottomBarScreens/home_screen.dart';
import 'package:maezum/modules/bottomBarScreens/market_screen.dart';
import 'package:maezum/modules/bottomBarScreens/offers_screen.dart';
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
    if (openedFaqIndex == index) {
      openedFaqIndex = null; // لو ضغط عليه وهو مفتوح، يقفله
    } else {
      openedFaqIndex = index; // يفتح الجديد ويقفل الباقي
    }
    emit(FaqToggledState()); // عرف الحالة دي لو مش موجودة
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
    getProducts(selectedCategoryId!);
    emit(ChangeCategoryState());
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
    await DioHelper.getData(url: '/categories')
        .then((value) {
          Categories_list = value.data['data'];
          emit(AppGetCategories());
        })
        .catchError((error) {
          emit(AppErrorCategories(error.toString()));
        });
  }

  List<dynamic> products = [];
  Future<void> getProducts(int categoryId) async {
    emit(AppLoadProductState());
    products = [];
    int? id = categoryId;
    if (id != 0) {
      await DioHelper.getData(url: '/products/show/$id').then((value) {
        products = value.data['data'];
        emit(AppGetProductsState());
      });
    } else {
      DioHelper.getData(url: '/products').then((value) {
        products = value.data['data'];
        print(value.data);
        // print('catId: ${id}');
        emit(AppGetProductsState());
      });
    }
  }

  void changeAppMode(bool isDark) {
    this.isDark = isDark;
    // print('isDark: $isDark');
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

  //sliders
  List<dynamic> storesList = [];
  Future<void> getStores() async {
    slidersList = [];
    emit(AppLoadStoresStatus());
    await DioHelper.getData(url: '/stores')
        .then((value) {
          storesList = value.data['data'];
          emit(AppGetStoresStatus());
        })
        .catchError((onError) {
          emit(AppErrorStoresStatus(onError.toString()));
        });
  }

  //Stores
  List<dynamic> vendors = [];
  Future<void> getVendors() async {
    vendors = [];
    emit(AppLoadVendorsState());
    await DioHelper.getData(url: '/vendors')
        .then((value) {
          vendors = value.data['data'];
          emit(AppGetVendorsState());
        })
        .catchError((onError) {
          emit(AppErrorVendorsState(onError.toString()));
          print('Vendors: ${onError.toString()}');
        });
  }

  //vendors
  List<dynamic> tips = [];
  List<dynamic> supTips = [];

  Future<void> getTips() async {
    supTips = [];
    tips = [];
    emit(tipsLoadState());
    await DioHelper.getData(url: '/tips').then((value) {
      tips = value.data['data'];
      emit((tipsGetState()));
    });
  }

  String getValidImageUrl(String? url) {
    if (url != null && url.isNotEmpty && url.startsWith('http')) {
      return url;
    } else {
      return 'https://via.placeholder.com/150';
    }
  }

  List<dynamic> offers = [];

  Future<void> getOffers() async {
    offers = [];
    emit(AppLoadOffersState());
    await DioHelper.getData(url: '/offers')
        .then((value) {
          offers = value.data['data'];
          emit(AppGetOffersState());
        })
        .catchError((onError) {
          emit(AppErrorOffersState(onError.toString()));
          print("error offers ${onError.toString()}");
        });
  }

  List<dynamic> faqs = [];

  Future<void> getFaqs() async {
    faqs = [];
    emit(AppLoadFaqsState());
    await DioHelper.getData(url: '/faq')
        .then((value) {
          faqs = value.data['data'];
          emit(AppGetFaqsState());
        })
        .catchError((onError) {
          emit(AppErrorFaqsState(onError.toString()));
        });
  }

  double calculateTotalPrice(double basePrice, List variations) {
    double total = basePrice;

    for (var variant in variations) {
      final attrName = variant['attribute']['name']['ar'];
      final selectedName = selectedOptions[attrName];

      if (selectedName != null) {
        List options;
        if (variant['options'] is String) {
          options = jsonDecode(variant['options']);
        } else {
          options = variant['options'];
        }

        final selectedOption = options.firstWhere(
          (option) => option['name']['ar'] == selectedName,
          orElse: () => null,
        );

        if (selectedOption != null) {
          total += double.tryParse(selectedOption['price'].toString()) ?? 0.0;
        }
      }
    }

    return total;
  }

  void reservation(
    String name,
    String phone,
    String email,
    String address,
    String info,
    BuildContext context,
  ) {
    emit(LoadReservationsStatus());
    DioHelper.postData(
          url: "/reservations",
          data: {
            'name': name,
            'phone': phone,
            'email': email,
            'address': address,
            'info': info,
          },
        )
        .then((value) {
          emit(ReservationSavedStatus());
          if (value.data['status'] == 'success') {
            toastification.show(
              context: context,
              title: Text(
                "تم إرسال طلبك بنجاح ✔️ سوف يتم التواصل معك من قبل الإدارة .",
              ),
              autoCloseDuration: const Duration(seconds: 5),
            );
          }
        })
        .catchError((onError) {
          emit(ReservationErrorStatus(onError.toString()));
        });
  }

  String? whatsappNumber;
  String defaultMessage = "هل يمكنني معرفه المزيد عنكم ؟";

  Future<void> fetchWhatsAppNumber() async {
    emit(WhatsAppLoading());
    try {
      await DioHelper.getData2(url: '/settings').then((value) {
        whatsappNumber = value.data['data']['phone'];
        // print("settings : ${value.data['data']['phone']}");
      });
      emit(
        WhatsAppLoaded(phoneNumber: whatsappNumber!, message: defaultMessage),
      );
    } catch (e) {
      emit(WhatsAppError("خطأ في جلب رقم الواتساب: $e"));
    }
  }

  Future<void> openWhatsApp() async {
    if (whatsappNumber == null) {
      print('whatsapp : $whatsappNumber');
      Toastification().show(title: const Text("الرقم غير متاح"));
      return;
    }

    final Uri url = Uri.parse(
      "https://wa.me/$whatsappNumber?text=${Uri.encodeComponent(defaultMessage)}",
    );

    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      Toastification().show(title: const Text("تعذر فتح واتساب"));
    }
  }

  List<SlidersModel> slidersList = [];
  List<HomeTitleModel> tipTile = [];
  List<dynamic> mainTip = [];
  List<HomeTitleModel> storeTitle = [];
  List<dynamic> stores = [];
  List<HomeTitleModel> vendorsTitle = [];
  // List<dynamic> vendors = [];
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
      final List vendorStoryJson = value.data['data']['vendorStatus'];
      print('$vendorStoryJson');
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
      final List allFaqJson = value.data['data']['all_faq']['all_faqs'];
      final List paymentMethodsTitleJson =
          value.data['data']['paymentMethods']['payment_methods_title'];
      final List paymentMethodsJson =
          value.data['data']['paymentMethods']['paymentMethods'];
      slidersList = slidersJson.map((e) => SlidersModel.fromJson(e)).toList();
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
      allFaqs = allFaqJson;
      paymentMethodsTitle = paymentMethodsTitleJson
          .map((e) => HomeTitleModel.fromJson(e))
          .toList();
      paymentMethods = paymentMethodsJson
          .map((e) => PaymentMethodsModel.fromJson(e))
          .toList();
      vendorSotry = vendorStoryJson
          .map((e) => VendorStory.fromJson(e))
          .toList();
      emit(AppLoadedState());
    } catch (error) {
      print("${error.toString()}");
      emit(HomeAppErrorState(error.toString()));
    }
  }
}
