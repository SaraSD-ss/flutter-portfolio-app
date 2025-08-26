class User {
  int? id;
  String? username;
  String? password;
  String? fullName;
  String? city;
  String? address;
  bool? isver;
  String? code;

  User(
      {this.id,
        this.username,
        this.password,
        this.fullName,
        this.city,
        this.address,
        this.isver,
        this.code});

  User.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    username = json['username'];
    password = json['Password'];
    fullName = json['fullName'];
    city = json['city'];
    address = json['address'];
    isver = json['isver'];
    code = json['code'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['username'] = this.username;
    data['password'] = this.password;
    data['fullName'] = this.fullName;
    data['city'] = this.city;
    data['address'] = this.address;
    data['isver'] = this.isver;
    data['code'] = this.code;
    return data;
  }
}