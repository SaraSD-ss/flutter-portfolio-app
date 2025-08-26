import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:store2025/constants.dart';
import 'package:store2025/controller/Product-view-controlller.dart';
import 'package:store2025/controller/cart-controller.dart';
import '../controller/home-controllers.dart';
import '../models/Product.dart';
import '../wedgets/colors.dart';
import 'ProductDetails.dart';

class Productsview extends StatelessWidget {
  Productsview({super.key});
  final ProductViewController productViewController = Get.put(ProductViewController());
  final CartController cartController = Get.put(CartController());
  final HomeController homeController = Get.put(HomeController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: c4,

      appBar:
      AppBar(
        backgroundColor: c4,
        title: Text(productViewController.text, style: TextStyle(fontFamily: f2, color: c1,fontSize: 30)),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: productViewController.showListProduct.length,
        itemBuilder: (context, i) {
          Product product = productViewController.showListProduct[i];

          return Card(
            color: c33,
            elevation: 5,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
            margin: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
            child: InkWell(
              onTap: () {
                cartController.indexOfProduct = product.id! - 1;
               // cartController.amount = 1;
                Get.to(() => ProductDetails());
              },
              child: Padding(
                padding: const EdgeInsets.all(10),
                child: Row(
                  children: [
                    // Product Image
                    ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Image.network(
                        '$baseUrl/${product.image}',
                        fit: BoxFit.cover,
                        width: 130,
                        height: 200,
                      ),
                    ),
                    const SizedBox(width: 10),

                    // Product Details
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            product.name ?? 'Product Name',
                            style:  TextStyle(fontSize: 22, fontWeight: FontWeight.bold,color: c1,fontFamily: f2),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                           SizedBox(height: 6),
                          Text(
                            '${product.price}ل.س',
                            style:  TextStyle(fontSize: 16, color: Colors.green),
                          ),
                           SizedBox(height: 6),
                          Text(
                            product.description != null && product.description!.length > 50
                                ? '${product.description!.substring(0, 50)}...'
                                : product.description ?? '',
                            style: TextStyle(fontSize: 14, color: Colors.grey[700]),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                           SizedBox(height: 8),

                          // Rating Bar
                          RatingBar.builder(
                            initialRating: 4.0,
                            minRating: 1,
                            direction: Axis.horizontal,
                            allowHalfRating: true,
                            itemCount: 5,
                            itemSize: 20,
                            itemPadding: const EdgeInsets.symmetric(horizontal: 1.0),
                            itemBuilder: (context, _) => const Icon(
                              Icons.star,
                              color: Colors.amber,
                            ),
                            onRatingUpdate: (rating) {
                              print(rating);
                            },
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
      bottomNavigationBar: GetBuilder<HomeController>(
        builder: (_) => CurvedNavigationBar(
          backgroundColor: c4,
          color: c1,
          buttonBackgroundColor: c4,
          height: 60,
          index: homeController.currentIndex,
          animationDuration: Duration(milliseconds: 300),
          onTap: (index) {
            homeController.setCurrentIndex(index);
          },
          items: [           Icon(Icons.home, size: 30, color: c3),
            Icon(Icons.add_chart_outlined, size: 30, color: c3),
            Icon(Icons.favorite, size: 30, color: c3),
            Icon(Icons.shopping_cart, size: 30, color: c3),
          ],
        ),
      ),
    );
  }
}
