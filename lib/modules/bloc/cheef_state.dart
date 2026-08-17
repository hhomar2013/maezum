import 'package:maezum/models/vendor_items_model.dart';

abstract class CheefState {}

class CheefInitialState extends CheefState {}

class LoadCategoriesState extends CheefState {}

class GetCategoriesState extends CheefState {}

class CheefLoadState extends CheefState {}

class CheefGetState extends CheefState {}

class CheefErrorState extends CheefState {
  final String error;
  CheefErrorState(this.error);
}

class CheefLoadCategories extends CheefState {}

class CheefGetCategories extends CheefState {}

class CheefErrorCategories extends CheefState {
  final String error;
  CheefErrorCategories(this.error);
}

class CheefLoadProductState extends CheefState {}

class CheefGetProductsState extends CheefState {}

class LoadingSelectedVariant extends CheefState {}

class getSelectedVariant extends CheefState {}

class CheefVariantChanged extends CheefState {}

class CheefQuantityChanged extends CheefState {}

class CheefProductLoaded extends CheefState {
  final VendorItemsModel product;
  CheefProductLoaded(this.product);
}

class UpdateCheeftState extends CheefState {}

class ErrorCheefState extends CheefState {}

class StoreCartLoadingState extends CheefState {}

class StoreCartSuccessState extends CheefState {}

class StoreCartErrorState extends CheefState {
  final String error;
  StoreCartErrorState(this.error);
}

class getTotalCheefCart extends CheefState {
  final int total;
  getTotalCheefCart(this.total);
}

class getCheefOutOrderState extends CheefState {}

class cheefPaymentLoadedState extends CheefState {}

class CheefCartCountUpdated extends CheefState {
  final int count;
  CheefCartCountUpdated(this.count);
}
