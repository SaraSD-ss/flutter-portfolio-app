import 'package:get/get.dart';
import 'package:store2025/layouts/products-view.dart';

import '../models/Product.dart';
class ProductViewController extends GetxController{


  List<Product>showListProduct=[];
  String text='';
  void setText(String text)
  {
    this.text=text;
  }
  void byCompany(List<Product>list,int companyId)
  {    showListProduct.clear();

  for(int i=0;i<list.length;i++)
    {
      if(list[i].companyId==companyId)
      {

        showListProduct.add(list[i]);
      }
    }
    Get.to(Productsview());
  }
  void byCategory(List<Product>list,int categoryId){
    showListProduct.clear();
  {
    showListProduct=[];
  for(int i=0;i<list.length;i++)
  {
  if(list[i].categoriesId==categoryId)
  {
  showListProduct.add(list[i]);
  }
  }
    Get.to(Productsview());

  }
  }

}