


class  Category {

  int? id;
  String? categoryname;


  Category({this.id, categoryname});


  Category.fromjson(Map<String, dynamic> json){
    id = json['id'];
    categoryname = json['categoryname'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['categoryname'] = this.categoryname;
    return data;


  }

}