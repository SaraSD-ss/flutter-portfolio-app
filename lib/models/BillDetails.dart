class BillDetails {
  int? id;
  int? billid;
  int? productid;
  int? amount;

  BillDetails({this.id, this.billid, this.productid, this.amount});

  BillDetails.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    billid = json['billid'];
    productid = json['productid'];
    amount = json['amount'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['billid'] = this.billid;
    data['productid'] = this.productid;
    data['amount'] = this.amount;
    return data;
  }
}
