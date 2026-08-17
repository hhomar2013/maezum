import 'dart:convert';

class Productsmodel {
  late int id;
  late String nameAr;
  late double price;
  late String currency;
  late List<dynamic> categories;
  late List<dynamic> variants;
  late List<dynamic> addons;

  Productsmodel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    nameAr = json['nameAr'];
    price = json['price'];
    currency = json['currency'];
    categories = json['categories'];
    variants = json['variants'];
    addons = json['addons'];

  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = id;
    data['nameAr'] = nameAr;
    data['price'] = price;
    data['currency'] = currency;
    data['categories'] = categories;
    data['variants'] = variants;
    data['addons'] = addons;
    return data;
  }
}
