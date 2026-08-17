class AppSettingModel {
  late String nameAr;
  late String nameEn;
  late String email;
  late String phone;
  late String country;
  late String current_currency;
  late String logo;
  late String favicon;
  late String appLink;

  AppSettingModel.fromJson(Map<dynamic,dynamic> json){
    nameAr = json['nameAr'];
    nameEn = json['nameEn'];
    email = json['email'];
    phone = json['phone'];
    country = json['country'];
    current_currency = json['current_currency'];
    logo = json['logo'];
    favicon = json['favicon'];
    appLink = json['api_link'];
  }

  Map<dynamic, dynamic> toJson() {
    final Map<dynamic, dynamic> data = new Map<String, dynamic>();
    data['nameAr'] = nameAr;
    data['nameEn'] = nameEn;
    data['email'] = email;
    data['phone'] = phone;
    data['country'] = country;
    data['current_currency'] = current_currency;
    data['logo'] = logo;
    data['favicon'] = favicon;
    data['api_link'] = appLink;
    return data;
  }

}