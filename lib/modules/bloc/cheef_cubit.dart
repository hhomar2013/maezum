import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:maezum/models/PaymentMethodsModel.dart';
import 'package:maezum/models/cheefCartModel.dart';
import 'package:maezum/models/vendor_items_model.dart';
import 'package:maezum/models/vendor_section_model.dart';
import 'package:maezum/modules/bloc/cheef_state.dart';
import 'package:maezum/modules/bloc/cubit.dart';
import 'package:maezum/modules/cheefs/widgets/chef_product_details.dart';
import 'package:maezum/shared/components/constant.dart';
import 'package:maezum/shared/network/online/dio_helper.dart';

import '../../shared/network/locale/cash_helper.dart';

class cheefCubit extends Cubit<CheefState> {
  cheefCubit() : super(CheefInitialState());

  static cheefCubit get(context) => BlocProvider.of(context);

  List<dynamic> Categories = [];
  int? selectedCategoryId;
  int? cheefID;
  int selectedVariantIndex = 0;
  List<int> quantities = [];
  int? selectedCheef;

  List<PaymentMethodsModel> payments = [];

  void getPaymentMethods() {
    payments = [];

    DioHelper.getData(url: "/all_PaymentMethods").then((value) {
      payments = (value.data['data'] as List)
          .map((e) => PaymentMethodsModel.fromJson(e))
          .toList();

      print("Payments : ${payments.map((e) => e.name).toList()}");
      emit(cheefPaymentLoadedState());
    });
  }

  List<dynamic> cheefs = [];

  void getCheefs() {
    cheefs = [];
    emit(CheefLoadState());
    DioHelper.getData(url: '/vendors')
        .then((value) {
          cheefs = value.data['data'];
          //  print('Vendors: ${vendors}');
          emit(CheefGetState());
        })
        .catchError((onError) {
          emit(CheefErrorState(onError.toString()));
          print('Vendors: ${onError.toString()}');
        });
  }

  //vendors

  List<VendorSectionModel> Categories_list = [];

  void CallCheefCategories(int cheefID) {
    emit(CheefLoadCategories());
    DioHelper.getData(url: '/vendor/categories/${cheefID}')
        .then((value) {
          selectedCheef = null;
          Categories_list = (value.data['data'] as List)
              .map((e) => VendorSectionModel.fromJson(e))
              .toList();
          // print("Categories List ${Categories_list}");
          selectedCheef = cheefID;
          print('Selected cheef Id $selectedCheef');
          emit(CheefGetCategories());
        })
        .catchError((error) {
          emit(CheefErrorCategories(error.toString()));
        });
  }

  void changeSelectedCategory(int? id) {
    selectedCategoryId = id;
    getProducts(selectedCategoryId!);
    emit(GetCategoriesState());
  }

  List<VendorItemsModel> products = [];

  void getProducts(int categoryId) {
    emit(CheefLoadProductState());
    products = [];
    int? id = categoryId;
    if (id != 0) {
      DioHelper.getData(url: '/vendor/items/$id').then((value) {
        products = (value.data['data'] as List)
            .map((e) => VendorItemsModel.fromJson(e))
            .toList();
        emit(CheefGetProductsState());
      });
    } else {
      emit(CheefLoadProductState());
      products = [];
      DioHelper.getData(url: '/vendor/items/show_all/${this.cheefID}').then((
        value,
      ) {
        products = (value.data['data'] as List)
            .map((e) => VendorItemsModel.fromJson(e))
            .toList();
        // print("${value.data['data']}");
        emit(CheefGetProductsState());
      });
    }
  }

  //   qty lists
  void initQuantities(int length) {
    quantities = List.filled(length, 1); // الكمية الافتراضية 1
  }

  void loadProduct(VendorItemsModel product) {
    selectedVariantIndex = 0; // reset
    emit(CheefProductLoaded(product));
  }

  void changeVariantIndex(int index) {
    selectedVariantIndex = index;
    emit(CheefVariantChanged());
  }

  void increaseQty(int index) {
    quantities[index]++;
    emit(CheefQuantityChanged());
  }

  void decreaseQty(int index) {
    if (quantities[index] > 1) {
      quantities[index]--;
      emit(CheefQuantityChanged());
    }
  }

  // Future<void> storeToCart({
  //   required int customerId,
  //   required int itemId,
  //   required int itemVariationId,
  //   required int quantity,
  //   required double price,
  //   required double total,
  //   required String token,
  // }) async {
  //   emit(StoreCartLoadingState());
  //   try {
  //     final response = await DioHelper.postData(
  //           url: "/cheef-cart/store",
  //           data: {
  //             "customer_id": customerId,
  //             "item_id": itemId,
  //             "item_variation_id": itemVariationId,
  //             "quantity": quantity,
  //             "price": price,
  //             "total": total,
  //           },
  //           options: Options(headers: {"Authorization": "Bearer $token"}),
  //         )
  //         .then((value) {
  //           // print("Store to cart : ${value.data['data']}");
  //
  //           emit(StoreCartSuccessState());
  //         })
  //         .onError((error, stackTrace) {
  //           if (error is DioException) {
  //             final response = error.response;
  //             if (response != null && response.data != null) {
  //               print("Server Error: ${response.data}");
  //               final message = response.data['message'] ?? 'حدث خطأ غير متوقع';
  //               emit(StoreCartErrorState(message));
  //             } else {
  //               emit(StoreCartErrorState('فشل الاتصال بالسيرفر'));
  //             }
  //           } else {
  //             emit(StoreCartErrorState('حدث خطأ غير متوقع'));
  //           }
  //         });
  //   } catch (e) {
  //     print("❌ Error storing cart: $e");
  //     emit(StoreCartErrorState(e.toString()));
  //   }
  // }

  ///start Save to cart
  Future<void> storeToCart({
    required int customerId,
    required int itemId,
    required int itemVariationId,
    required int quantity,
    required double price,
    required double total,
    required String token,
  }) async {
    emit(StoreCartLoadingState());
    try {
      await DioHelper.postData(
        url: "/cheef-cart/store",
        data: {
          "customer_id": customerId,
          "item_id": itemId,
          "item_variation_id": itemVariationId,
          "quantity": quantity,
          "price": price,
          "total": total,
        },
        options: Options(headers: {"Authorization": "Bearer $token"}),
      );

      await getCheefCart();
      emit(StoreCartSuccessState());
    } catch (e) {
      emit(StoreCartErrorState(e.toString()));
    }
  }

  List<dynamic> cart = [];
  int userId = CacheHelper.getIntData(key: 'userId');
  final tokenCustomer = CacheHelper.getData2(key: 'token');

  Future<void> getCheefCart() async {
    DioHelper.getWithToken(
      url: "/cheef-cart/$userId",
      options: Options(headers: {"Authorization": "Bearer $tokenCustomer"}),
    ).then((value) {
      cart = (value.data['data'] as List)
          .map((e) => CheefCartModel.fromJson(e))
          .toList();

      emit(CheefCartCountUpdated(cart.length));
    });
  }

  List<dynamic> cheefOutOrder = [];

  Future<void> getCheefOutOrder(int vendorId) async {
    await DioHelper.getWithToken(
      url: "/cheef-out-order/$vendorId",
      options: Options(headers: {"Authorization": "Bearer $tokenCustomer"}),
    ).then((value) {
      cheefOutOrder = value.data['data'];
      print("cheefOutOrder : ${cheefOutOrder}");
      emit(getCheefOutOrderState());
    });
  }
}
