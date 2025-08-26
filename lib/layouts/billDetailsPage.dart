import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:store2025/constants.dart';
import 'package:store2025/models/BillDetails.dart';

import '../controller/bill-contreoller.dart';
import '../controller/home-controllers.dart';
import '../models/Product.dart';
import '../wedgets/colors.dart';
class BilldetailsPage extends StatelessWidget {
  BilldetailsPage({super.key});
   final HomeController homeController = Get.put(HomeController());
   final BillsController billsController =Get.put(BillsController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: c4,

        appBar:  AppBar(
        backgroundColor: c4,
        title: Text('التفاصيل', style: TextStyle(fontFamily: f2, color: c1,fontSize: 30)),
      ),
      body:

      GetBuilder<BillsController>(
          builder: (_)=>ListView.builder(itemCount: billsController.billDetailsList.length,
              itemBuilder:(context,i){
                BillDetails Details =billsController.billDetailsList[i];
                Product product =homeController.getProductById(Details.productid!)!;

                return Padding(
                  padding:  EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                  child: Container(
                    padding: EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15),
                      color: c3,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          spreadRadius: 2,
                          blurRadius: 8,
                          offset: Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Image.network('${baseUrl}/${product.image}',width: 200,height: 200,),
                            Column(
                              children: [
                                Text('رقم المنتج:${Details.productid}',style: TextStyle(
                                  fontFamily: f2,
                                  color: c1,
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),),
                                Text('اسم المنتج:${product.name}',style: TextStyle(
                                  fontFamily: f2,
                                  color: c1,
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),),
                                Text('سعر المنتج:${product.price}',style: TextStyle(
                                  fontFamily: f2,
                                  color: c1,
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),),
                                Text('الكمية:${Details.amount}',style: TextStyle(
                                  fontFamily: f2,
                                  color: c1,
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),),
                                Text('الاجمالي:${(Details.amount!*double.parse(product.price!))}',style: TextStyle(
                                  fontFamily: f2,
                                  color: c1,
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),),

                              ],
                            )
                          ],
                        ),

                        SizedBox(height: 12),

                      ],
                    ),
                  ),
                );



              }),)
    );
  }
}
