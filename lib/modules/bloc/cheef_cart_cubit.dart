import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:maezum/models/cheefCartModel.dart';
import 'package:maezum/modules/bloc/cheef_cart_state.dart';
import 'package:maezum/modules/bloc/cheef_cubit.dart';
import 'package:maezum/shared/components/constant.dart';
import 'package:maezum/shared/network/locale/cash_helper.dart';
import 'package:maezum/shared/network/online/dio_helper.dart';
import 'package:toastification/toastification.dart';

class CheefCartCubit extends Cubit<CheefCartState> {
  CheefCartCubit() : super(initialCheefCartState());

  static CheefCartCubit get(context) => BlocProvider.of(context);
  List<dynamic> OrderData = [];
  List<CheefCartModel> cart = [];
  int userId = CacheHelper.getIntData(key: 'userId');
  final tokenCustomer = CacheHelper.getData2(key: 'token');
  String OrderTypeIndex = "";

  void changeOrderType(String index) {
    OrderTypeIndex = index.toString();
    emit(orderTypeChanged());
  }

  void getCart() {
    cart = [];
    DioHelper.getWithToken(
      url: "/cheef-cart/$userId",
      options: Options(headers: {"Authorization": "Bearer $tokenCustomer"}),
    ).then((value) {
      cart = (value.data['data'] as List)
          .map((e) => CheefCartModel.fromJson(e))
          .toList();
      emit(GetCartState());
    });
  }

  void updateQuantity(int id, int newQuantity) {
    final index = cart.indexWhere((item) => item.id == id);
    if (index != -1) {
      cart[index] = CheefCartModel(
        id: cart[index].id,
        itemId: cart[index].itemId,
        customerId: cart[index].customerId,
        itemVariationId: cart[index].itemVariationId,
        quantity: newQuantity,
        price: cart[index].price,
        total: cart[index].price * newQuantity,
        name: cart[index].name,
        vName: cart[index].vName,
        vendorId: cart[index].vendorId,
      );
      emit(UpdateCartState());
    }
  }

  void removeItem(int id) {
    // final updated = cart.removeWhere((item) => item.id == id);
    final updated = List<CheefCartModel>.from(cart)
      ..removeWhere((item) => item.id == id);
    cart = updated;
    emit(UpdatedCartState());
  }

  double getTotalPrice() {
    return cart.fold(0, (sum, item) => sum + item.total);
  }

  void updateQuantityOnServer(int id, int newQuantity) {
    DioHelper.putData(
          url: "/cheef-cart/update/$id",
          queryParameters: {"quantity": newQuantity},
          options: Options(headers: {"Authorization": "Bearer $tokenCustomer"}),
        )
        .then((value) {
          final rawData = value.data['data'];

          List<CheefCartModel> carts = [];
          print("Cart update : $rawData");
          if (rawData is Map<String, dynamic>) {
            carts.add(CheefCartModel.fromJson(rawData));
          } else if (rawData is List) {
            carts = rawData.map((e) => CheefCartModel.fromJson(e)).toList();
          }

          for (var updated in carts) {
            final index = cart.indexWhere((item) => item.id == updated.id);
            if (index != -1) {
              cart[index] = updated;
            } else {
              cart.add(updated);
            }
          }
          emit(UpdateCartState());
        })
        .catchError((error) {
          print("Error updating cart: $error");
          emit(ErrorCartState());
        });
  }

  Future<void> deleteCartItem(int id) async {
    await DioHelper.deleteData(
          url: "/cheef-cart/$id",
          options: Options(headers: {"Authorization": "Bearer $tokenCustomer"}),
        )
        .then((response) {
          if (response.statusCode == 200) {
            print(response.data['message']); // deleted
            Toastification().show(title: Text("تم الحذف من السله"));
            getCart(); // دالة بتجيب الكارت كله من السيرفر
            emit(CartSuccessDeletedState());
          }
        })
        .catchError((error) {
          print("Error deleting cart item: $error");
          emit(CartErrorDeletedState(error));
        });
  }

  Future<void> saveCheefOrder(List<CheefCartModel> cartItems) async {
    emit(StoreOrderLoadingState());
    final vendorId = cartItems.isNotEmpty ? cartItems.first.vendorId : null;
    final body = {
      'customer_id': userId,
      'vendor_id': vendorId,
      'total': cartItems.fold(0.0, (sum, item) => sum + item.total),
      'type': 'now',
      'payment_method_id': 1,
      'items': cartItems.map((item) => item.toJson()).toList(),
      'status': 'Cash',
    };
    OrderData = [];
    await DioHelper.postData(
          url: "/cheef-order",
          data: body,
          options: Options(headers: {"Authorization": "Bearer $tokenCustomer"}),
        )
        .then((value) {
          // print("Order saved : ${value.data['data']} ");
          OrderData = value.data['data'];
          Toastification().show(title: Text("تم إنشاء طلبك بنجاح"));
          getCart();
          emit(StoreOrderSuccessState());
        })
        .catchError((onError) {
          print("Order error : ${onError.toString()} ");
          emit(StoreOrderErrorState(onError.toString()));
        });
  }

  void clearCartLocal() {
    cart = []; // مسح القائمة
    emit(UpdateCartState()); // بتبعت الحالة الجديدة عشان الـ UI يتحدث فوراً
  }
}
