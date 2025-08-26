class Product {
  int? id;
  String? name;
  String? price;
  String? image;
  int? companyId;
  int? categoriesId;
  String? description;
  int? numberOfSeen;

  Product(
      {this.id,
        this.name,
        this.price,
        this.image,
        this.companyId,
        this.categoriesId,
        this.description,
        this.numberOfSeen});

  Product.fromJson(Map<String, dynamic> json) {

    id = json['id'];
    name = json['name'];
    price = json['price'];
    image = json['image'];
    companyId = json['companyId'];
    categoriesId = json['categoriesId'];
    description = json['description'];
    numberOfSeen = json['numberOfSeen'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    data['price'] = this.price;
    data['image'] = this.image;
    data['companyId'] = this.companyId;
    data['categoriesId'] = this.categoriesId;
    data['description'] = this.description;
    data['numberOfSeen'] = this.numberOfSeen;
    return data;
  }
}