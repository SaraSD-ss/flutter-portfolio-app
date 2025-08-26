import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:store2025/models/Product.dart';

import '../constants.dart';
import '../wedgets/colors.dart';

class CartController extends GetxController{
  List<String>cartList=[];
  List<Product>productsList=[];
  late SharedPreferences pref;
  String token="";
  double total=0;
  int indexOfProduct=0;
  int amount=1;
  List<String> favList = [];


  @override
  Future<void> onInit() async {
    // TODO: implement onInit
    super.onInit();
    pref=await SharedPreferences.getInstance();
    token=pref.getString("token")!;
    getAllProducts();
    getFav();

  }



  void addToFav(int? id) {
    bool found=false;
    for(int i=0;i<favList.length;i++){
      if (int.parse(favList[i])==id) {
        found = true;
        break;}}
    if(!found) {
      favList.add('$id');
      pref.setStringList('favorite', favList);
      Get.snackbar("", "تمت اضافته للمفضلة !");
    }
    Get.snackbar("", "موجود مسبقا !");

  }



  void getFav() {
    favList = pref.getStringList('favorite')?.where((item) => item.isNotEmpty).toList() ?? [];
    update();
  }

  Future<void> deleteItemF(int i) async {
    favList.removeAt(i);
    await pref.setStringList('favorite', favList);
    update();
  }

  Future<void> getAllProducts() async {
    token = pref.getString("token")!;
    final response = await http.get(Uri.parse(productsUrl),
        headers: {
          "Content-Type": "application/json",
          "Authorization": token
        });
    if (response.statusCode == 200) {
      List<dynamic>list = jsonDecode(response.body);
      productsList = list.map((e) => Product.fromJson(e)).toList();
      getCart();
    }
  }

  Product? getProductById(int id){
    late Product product;
    for(int i=0;i<productsList.length;i++){
      if(productsList[i].id==id){
        product=productsList[i];
        return product;
      }}
    return null;
  }

  void getCart()  {
    cartList=pref.getStringList('cart')??[];
    getTotal();
  }

  void getTotal() {
    total = 0;
    for (int i = 0; i < cartList.length; i++) {
      int id = int.parse(cartList[i].split(',').first);
      int amount = int.parse(cartList[i].split(',').last);
      Product product = getProductById(id)!;

      total +=int.parse( product.price!) * amount;
    }
    update();
  }


  deleteItem(int i) async {
    cartList.removeAt(i);
    await pref.setStringList('cart', cartList);
    getTotal();

  }

  void incAmount({int index=-1}) {
    if(index==-1){
      amount++;
      update();}
    else{
      int amount_=int.parse(cartList[index].split(',').last);
      amount_++;
      String id=cartList[index].split(',').first;
      cartList[index]="$id,$amount_";
      pref.setStringList('cart', cartList);
      getTotal();
    }
  }

  void decAmount({int index=-1}) {
    if(amount>1) {
      if(index==-1) {amount--;
      update();
      }
      else{
        int amount_=int.parse(cartList[index].split(',').last);
        if(amount_>1) {
          amount_--;
          String id = cartList[index].split(',').first;
          cartList[index] = "$id,$amount_";
          pref.setStringList('cart', cartList);
          getTotal();
        }
      }
    }
  }

  void addToCart(int? id) {
    bool found=false;
    for(int i=0;i<cartList.length;i++){
      if (int.parse(cartList[i].split(',').first)==id) {
        found = true;
        break;}}
    if(!found) {
      cartList.add('$id,$amount');
      pref.setStringList('cart', cartList);
      Get.snackbar(
        "",
        "تمت اضافته للسلة ",
      );
    }
    else{

        Get.snackbar("",
          "موجود مسبقا"
        );
      }

  }

  Future<void> sendBill() async {
    token =pref.getString('token')!;
    final response=await http.post(Uri.parse(BillUrl),
        headers: {
          "Content-Type": "application/json",
          "Authorization": token
        },
        body:jsonEncode({"username":pref.getString('username')??"5555",
          "total":total
        }));
    print(response.body);

    if(response.statusCode==200){
      int id=jsonDecode(response.body)['id'];
      for(int i=0;i<cartList.length;i++){
        String cart=cartList[i];
        await sendBillDetails(cart.split(',').first,cart.split(',').last,id);

      }
      cartList.clear();
      pref.setStringList('cart', cartList);
      update();
      getTotal();

    }

  }

  Future<void> sendBillDetails(String first, String last, int id)  async {
    token =pref.getString('token')!;
    final response=await http.post(Uri.parse(BillDetailsUrl),
        headers: {
          "Content-Type": "application/json",
          "Authorization": token
        },
        body:jsonEncode({
          "billId":id,
          "amount":last,
          "productId":first,
        }));
    print(response.body);

    if(response.statusCode==200){
      Get.snackbar(
        "",
        "تم تثبيت الطلبية",
      );
    }

  }

}