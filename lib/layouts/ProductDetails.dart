import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:get/get.dart';
import 'package:store2025/controller/cart-controller.dart';
import 'package:store2025/controller/home-controllers.dart';

import '../constants.dart';
import '../models/Product.dart';
import '../wedgets/colors.dart';

class ProductDetails extends StatelessWidget {
  ProductDetails({super.key});
  final HomeController homeController = Get.put(HomeController());
  final CartController cartController = Get.put(CartController());

  @override
  Widget build(BuildContext context) {
    Product product = homeController.productsList[cartController.indexOfProduct];
    return Scaffold(
      backgroundColor: c5,
      appBar: AppBar(
        backgroundColor: c5,
        title: Text(
          'تفاصيل المنتج',
          style: TextStyle(
            fontFamily: f2,
            color: c1,
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 20),
            // Product Image and Name
            Container(
              margin: EdgeInsets.symmetric(horizontal: 20),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15),
                color: c3,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    spreadRadius: 3,
                    blurRadius: 10,
                    offset: Offset(0, 5),
                  ),
                ],
              ),
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text(
                      '${product.name}',
                      style: TextStyle(
                        fontSize: 28,
                        fontFamily: f2,
                        fontWeight: FontWeight.bold,
                        color: c1,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                  Row(
                    children: [
                      Container(
                        width: 180,
                        height: 250,
                        margin: EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(15),
                          color: Colors.white,
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(15),
                          child: Image.network(
                            '$baseUrl/${product.image}',
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 15),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                product.description!,
                                style: TextStyle(
                                  fontSize: 14,
                                  color: Colors.black87,
                                  height: 1.6,
                                  letterSpacing: 0.4,
                                  fontFamily: f,
                                ),
                                textAlign: TextAlign.justify,
                              ),
                              SizedBox(height: 15),
                              Row(
                                children: [
                                  Icon(Icons.visibility, size: 18, color: Colors.grey),
                                  SizedBox(width: 5),
                                  Text(
                                    '${product.numberOfSeen} مشاهدات',
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: Colors.grey,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(height: 20),
            // Pricing and Buttons
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: cartController.incAmount,
                  child: Icon(Icons.add, size: 18),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: c1,
                    foregroundColor: c5,
                    shape: CircleBorder(),
                    padding: EdgeInsets.all(15),
                    elevation: 4,
                  ),
                ),
                SizedBox(width: 10),
                ElevatedButton(
                  onPressed: cartController.decAmount,
                  child: Icon(Icons.remove, size: 18),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: c1,
                    foregroundColor: c5,
                    shape: CircleBorder(),
                    padding: EdgeInsets.all(15),
                    elevation: 4,
                  ),
                ),
              ],
            ),
            SizedBox(height: 10),
            Center(
              child: Text(
                product.price!,
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.green,
                ),
              ),
            ),
            GetBuilder<CartController>(
              builder: (_) => Center(
                child: Text(
                  ' الكمية :${cartController.amount}',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: c1,
                  ),
                ),
              ),
            ),
            SizedBox(height: 20),
            // Add to Cart Button
            Center(
              child: ElevatedButton(
                onPressed: () => cartController.addToCart(product.id),
                child: Text("اضافة للسلة",style: TextStyle(
                  fontFamily: f2,
                  color: c4
                ),),
                style: ElevatedButton.styleFrom(

                  backgroundColor: c1,
                  foregroundColor: c5,
                  padding: EdgeInsets.symmetric(horizontal: 40, vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  textStyle: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  elevation: 6,
                ),
              ),
            ),
            SizedBox(height: 20),
            // Ratings Section
            Center(
              child: RatingBar.builder(
                initialRating: 4.0,
                minRating: 1,
                direction: Axis.horizontal,
                allowHalfRating: true,
                itemCount: 5,
                itemSize: 30,
                itemPadding: EdgeInsets.symmetric(horizontal: 4.0),
                itemBuilder: (context, _) => Icon(Icons.star, color: Colors.amber),
                onRatingUpdate: (rating) {
                  print(rating);
                },
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: GetBuilder<HomeController>(
        builder: (_) => CurvedNavigationBar(
          backgroundColor: c4,
          color: c1,
          buttonBackgroundColor: c4,
          height: 60,
          index: homeController.currentIndex,
          animationDuration: Duration(milliseconds: 300),
          onTap: (index) => homeController.setCurrentIndex(index),
          items: [
            Icon(Icons.home, size: 30, color: c3),
            Icon(Icons.add_chart_outlined, size: 30, color: c3),
            Icon(Icons.favorite, size: 30, color: c3),
            Icon(Icons.shopping_cart, size: 30, color: c3),
          ],
        ),
      ),
    );
  }
}
