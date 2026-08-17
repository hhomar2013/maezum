import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:maezum/models/MarketCategories.dart';
import 'package:maezum/shared/components/constant.dart';
import '../../../models/CartItemModel.dart';
import '../../../models/MarketModel.dart';
import '../../../shared/network/online/dio_helper.dart';
import 'market_state.dart';

class MarketCubit extends Cubit<MarketStates> {
  MarketCubit() : super(MarketInitialState());

  static MarketCubit get(context) => BlocProvider.of(context);

  List<MarketCategoriesModal> categoriesList = [];
  List<MarketModel> allProducts = [];
  int selectedCategoryId = 0; // 0 يعني "الكل"

  void getCategories() {
    emit(MarketGetCategoriesLoadingState());
    DioHelper.getData(url: '/categories')
        .then((value) {
          categoriesList = (value.data['data'] as List)
              .map((e) => MarketCategoriesModal.fromJson(e))
              .toList();
          emit(MarketGetCategoriesSuccessState());
        })
        .catchError((error) {
          print(error.toString());
          emit(MarketGetCategoriesErrorState(error.toString()));
        });
  }

  void getMarketProducts() {
    emit(MarketGetProductsLoadingState());
    DioHelper.getData(url: '/market/items')
        .then((value) {
          allProducts = (value.data['data'] as List)
              .map((e) => MarketModel.fromJson(e))
              .toList();
          emit(MarketGetProductsSuccessState());
        })
        .catchError((error) {
          print(error.toString());
          emit(MarketGetProductsErrorState(error.toString()));
        });
  }

  void changeCategory(int categoryId) {
    selectedCategoryId = categoryId;
    emit(MarketChangeCategoryState());
  }

  List<MarketModel> getFilteredProducts() {
    if (selectedCategoryId == 0) {
      return allProducts;
    }
    return allProducts
        .where((element) => element.categoryId == selectedCategoryId)
        .toList();
  }

  List<CartItemModel> cartItems = [];
  void addToCartLocal({
    required MarketModel product,
    required int quantity,
    required double selectedPrice, // السعر المختار بناءً على الحجم
    required String selectedVariation, // اسم الحجم المختار
  }) {
    // البحث عن المنتج بنفس الـ ID ونفس الحجم (Variation)
    int index = cartItems.indexWhere(
      (element) =>
          element.productId == product.id &&
          element.variationName == selectedVariation,
    );

    if (index != -1) {
      // لو نفس المنتج بنفس الحجم موجود، زود الكمية بس
      cartItems[index].quantity += quantity;
    } else {
      // لو منتج جديد أو نفس المنتج بس بحجم مختلف، ضيفه كسطر جديد في السلة
      cartItems.add(
        CartItemModel(
          productId: product.id!,
          name: product.arName!,
          image: product.image!,
          price: selectedPrice, // السعر اللي جالنا من صفحة التفاصيل
          variationName: selectedVariation, // اسم الحجم (وسط، كبير، إلخ)
          quantity: quantity,
        ),
      );
    }

    emit(MarketChangeCategoryState());
  }

  void checkOutOrder({required int customerId, required String address}) {
    emit(MarketAddToCartLoadingState());
    List<Map<String, dynamic>> itemsJson = cartItems
        .map((e) => e.toJson())
        .toList();
    DioHelper.postData(
          url: '/market/store',
          data: {
            "customer_id": customerId,
            "delivery_address": address,
            "payment_method": "cash",
            "items": itemsJson,
          },
          options: Options(headers: {"Authorization": "Bearer $token"}),
        )
        .then((value) {
          cartItems.clear();
          emit(MarketAddToCartSuccessState());
        })
        .catchError((error) {
          print("${error.toString()}");
          emit(MarketAddToCartErrorState(error.toString()));
        });
  }

  void updateQuantity(int productId, int newQuantity) {
    if (newQuantity <= 0) {
      cartItems.removeWhere((item) => item.productId == productId);
    } else {
      int index = cartItems.indexWhere((item) => item.productId == productId);
      if (index != -1) {
        cartItems[index].quantity = newQuantity;
      }
    }
    emit(MarketChangeCategoryState()); // ريفرش للـ UI
  }
}
