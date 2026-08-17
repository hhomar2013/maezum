class CategoriesModel {
  late int id;
  late List<dynamic> name;
  late String image;
  late bool status;
  late int parent_id;
  late DateTime created_at;
  late DateTime updated_at;

  CategoriesModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    image = json['image'];
    status = json['status'];
    parent_id = json['parent_id'] ?? '';
    created_at = json['created_at'];
    updated_at = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = id;
    data['name'] = name;
    data['image'] = image;
    data['status'] = status;
    data['parent_id'] = parent_id ?? '';
    data['created_at'] = created_at.toString();
    data['updated_at'] = updated_at.toString();
    return data;
  }
}
