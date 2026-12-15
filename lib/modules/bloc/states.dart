abstract class AppStates {}

class AppInitialState extends AppStates {}

class AppChangeBottomNavBarState extends AppStates {}

class AppChangeBottomSheetState extends AppStates {}

class AppChangeLanguageState extends AppStates {}

class AppChangeThemeModeState extends AppStates {}

class AppChangeAppModeState extends AppStates {}

class AppChangeAppDirectionState extends AppStates {}

class AppChangeAppLanguageState extends AppStates {}

class AppChangeAppThemeState extends AppStates {}

class AppChangeListItem extends AppStates {}

class AppLoadCategories extends AppStates {}

class AppGetCategories extends AppStates {}

class AppErrorCategories extends AppStates {
  final String error;

  AppErrorCategories(this.error);
}

class LanguageChanged extends AppStates {
  final String languageCode;

  LanguageChanged(this.languageCode);
}

class AppLoadingState extends AppStates {}

class AppLoadedState extends AppStates {}

class HomeAppErrorState extends AppStates {
  final String error;

  HomeAppErrorState(this.error);
}

class AppLoadSlidersStatus extends AppStates {}

class AppGetSlidersStatus extends AppStates {}

class AppErrorSlidersStatus extends AppStates {
  final String error;

  AppErrorSlidersStatus(this.error);
}

class AppLoadStoresStatus extends AppStates {}

class AppGetStoresStatus extends AppStates {}

class AppErrorStoresStatus extends AppStates {
  final String error;

  AppErrorStoresStatus(this.error);
}

class AppLoadVendorsState extends AppStates {}

class AppGetVendorsState extends AppStates {}

class AppErrorVendorsState extends AppStates {
  final String error;

  AppErrorVendorsState(this.error);
}

class AppLoadProductState extends AppStates {}

class AppGetProductsState extends AppStates {}

class tipsLoadState extends AppStates {}

class tipsGetState extends AppStates {}

class tipsErrorState extends AppStates {
  final String error;

  tipsErrorState(this.error);
}

// class AppLoadAppInfoState extends AppStates{}
// class AppGetAppInfoState extends AppStates{}
// class AppInfoErrorState extends AppStates {
//   final String error;
//   AppInfoErrorState(this.error);
// }

class AppLoadOffersState extends AppStates {}

class AppGetOffersState extends AppStates {}

class AppErrorOffersState extends AppStates {
  final String error;

  AppErrorOffersState(this.error);
}

class AppLoadFaqsState extends AppStates {}

class AppGetFaqsState extends AppStates {}

class AppErrorFaqsState extends AppStates {
  final String error;

  AppErrorFaqsState(this.error);
}

class AppLoadPaymentMethodsStatus extends AppStates {}

class AppGetPaymentMethodsStatus extends AppStates {}

class AppErrorPaymentMethodsState extends AppStates {
  final String error;

  AppErrorPaymentMethodsState(this.error);
}

class ChangeCategoryState extends AppStates {}

class ProductVariationSelectedState extends AppStates {}

class AppChangeSelectedVariantIndexState extends AppStates {}

class ReservationSavedStatus extends AppStates {}

class LoadReservationsStatus extends AppStates {}

class ReservationErrorStatus extends AppStates {
  final String error;

  ReservationErrorStatus(this.error);
}

class FaqToggledState extends AppStates {}

class WhatsAppLoading extends AppStates {}

class WhatsAppLoaded extends AppStates {
  final String phoneNumber;
  final String message;

  WhatsAppLoaded({required this.phoneNumber, required this.message});
}

class WhatsAppError extends AppStates {
  final String error;

  WhatsAppError(this.error);
}

class getTotalCheefCart extends AppStates {
  final int total;

  getTotalCheefCart(this.total);
}

class AppErrorProductsState extends AppStates {
  final String error;
  AppErrorProductsState(this.error);
}

class TipsErrorState extends AppStates {
  final String error;
  TipsErrorState(this.error);
}