abstract class CheefCartState {}
class initialCheefCartState extends CheefCartState{}
class LoadingCartState extends CheefCartState{}
class GetCartState extends CheefCartState{}
class UpdateCartState extends CheefCartState{}
class UpdatedCartState extends CheefCartState{}
class ErrorCartState extends CheefCartState{}


class StoreOrderLoadingState extends CheefCartState{}
class StoreOrderSuccessState extends CheefCartState{}
class StoreOrderErrorState extends CheefCartState{
  final String error;
  StoreOrderErrorState(this.error);
}

class CartSuccessDeletedState extends CheefCartState{}
class CartErrorDeletedState extends CheefCartState{
  final String error;
  CartErrorDeletedState(this.error);
}

class orderTypeChanged extends CheefCartState{}
