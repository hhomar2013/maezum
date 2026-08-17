abstract class MarketStates {}

class MarketInitialState extends MarketStates {}

// حالات جلب الأقسام
class MarketGetCategoriesLoadingState extends MarketStates {}
class MarketGetCategoriesSuccessState extends MarketStates {}
class MarketGetCategoriesErrorState extends MarketStates {
  final String error;
  MarketGetCategoriesErrorState(this.error);
}

// حالات جلب المنتجات
class MarketGetProductsLoadingState extends MarketStates {}
class MarketGetProductsSuccessState extends MarketStates {}
class MarketGetProductsErrorState extends MarketStates {
  final String error;
  MarketGetProductsErrorState(this.error){
    print(error.toString());
  }
}

// حالة تغيير القسم المختار (UI Update)
class MarketChangeCategoryState extends MarketStates {}

// حالات إضافة منتج للسلة (لو حبيت تربطها بالـ API)
class MarketAddToCartLoadingState extends MarketStates {}
class MarketAddToCartSuccessState extends MarketStates {}
class MarketAddToCartErrorState extends MarketStates {
  final String error;
  MarketAddToCartErrorState(this.error);
}