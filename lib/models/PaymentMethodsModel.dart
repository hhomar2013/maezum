import 'dart:convert';

class PaymentMethodsModel {
  late int id;
  late String name;
  late String code;
  late String provider;
  late String image;
  late Map<String, dynamic> config;

  // late JsonEncoder config;

  PaymentMethodsModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    code = json['code'];
    provider = json['provider'];
    image = json['image'];
    config = jsonDecode(json['config']); // مهم جداً

    // id = json['id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = id;
    data['name'] = name;
    data['code'] = code;
    data['provider'] = provider;
    data['image'] = image;
    data['config'] = config;
    return data;
  }
}
