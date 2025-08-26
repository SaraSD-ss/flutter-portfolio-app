import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:store2025/layouts/BillList.dart';
import 'package:store2025/layouts/FavoritesPage.dart';
import 'package:store2025/layouts/Home.dart';
import 'package:store2025/layouts/cartList.dart';
import 'package:store2025/layouts/login.dart';
import 'package:store2025/models/Product.dart';

import '../constants.dart';
import '../models/Company.dart';
import '../models/ads.dart';
import '../models/Category.dart';
class HomeController extends GetxController{
  @override
  late SharedPreferences pref;
  List<Ads> addList=[];
  List<Category>categoriesList=[];
  List<Company>companiesList=[];
  List<Product>productsList=[];
  List<Product> filteredProducts = [];
  List<Widget>adsItem=[];
  int indexOfProduct=0;

  int currentIndex=0;
  void setCurrentIndex(int x){
    currentIndex=x;
    if(x==0){Get.to(Home());}
    if(x==1){Get.to(BillList());}

    if(x==2){Get.to(FavoritesPage());}
    if(x==3){Get.to(Cartlist());}
    update();
  }






  String token="";
  Future<void> onInit() async {
    // TODO: implement onInit
    super.onInit();
    pref=await SharedPreferences.getInstance();
    token=pref.getString("token")!;
    getAllAds();
    getAllCategories();
    getAllCompanies();
    getAllProducts();
  }
  Future<void> getAllAds() async {
    token=pref.getString("token")!;

    final response=await http.get(Uri.parse(adsUrl),headers:
    {
      "Content_Type":"application/json",
      "Authorization":token
    }
    );

    if (response.statusCode==200){
      List<dynamic>list=jsonDecode(response.body);
      addList=list.map((e)=>Ads.fromJson(e)).toList();
      for(int i=0;i<addList.length;i++){
        adsItem.add(
            Container(
              margin: EdgeInsets.all(6),
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  image: DecorationImage(image: NetworkImage('$baseUrl/${addList[i].image!}'),
                      fit: BoxFit.cover)
              ),


            )
        );
        update();
      }
    }
else if(response.statusCode==403)
{Get.to(Login());}
else {print(response.body);}

  }

  Future<void> getAllCategories() async {
    token=pref.getString("token")!;

    final response = await http.get(Uri.parse(categoriesUrl),

        headers: {
          "Content-Type":"application/json",
          "Authorization": token
        }
    );
    if(response.statusCode==200){
List<dynamic>list=jsonDecode(response.body);
categoriesList=list.map((e)=>Category.fromJson(e)).toList();
update();
    }
    else if(response.statusCode==403){
      Get.to(Login());
    }

  }
  Future<void> getAllCompanies() async {
    token = pref.getString("token")!; 

    final response = await http.get(Uri.parse(companiesUrl),

        headers: {
          "Content-Type": "application/json",
          "Authorization": token
        }
    );
    if (response.statusCode == 200) {
      List<dynamic>list = jsonDecode(response.body);
      companiesList = list.map((e) => Company.fromJson(e)).toList();
      update();
    }
    else if (response.statusCode == 403) {
      Get.to(Login());
    }
  }

  Future<void> getAllProducts() async {

    token = pref.getString("token")!;

  final response = await http.get(Uri.parse(productsUrl),

      headers: {
        "Content-Type": "application/json",
        "Authorization": token
      }
  );
  if (response.statusCode == 200) {
    List<dynamic>list = jsonDecode(response.body);
    productsList = list.map((e) => Product.fromJson(e)).toList();
    update();
  }
  else if (response.statusCode == 403) {
    Get.to(Login());
  }
  }

  Product? getProductById(int id){
    late Product product;
    for(int i=0;i<productsList.length;i++){
      if(productsList[i].id==id){
        product=productsList[i];
        return product;
      }

    }
  }

  void searchProducts(String query) {
    if (query.isEmpty) {
      filteredProducts = []; // إفراغ القائمة المفلترة
    } else {
      filteredProducts = productsList
          .where((product) =>
      product.name?.toLowerCase().contains(query.toLowerCase()) ?? false)
          .toList();
    }
    update(); // تحديث الواجهة
  }
}
