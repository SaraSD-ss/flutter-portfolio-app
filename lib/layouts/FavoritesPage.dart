import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:store2025/controller/cart-controller.dart';
import 'package:store2025/models/Product.dart';
import '../constants.dart';
import '../controller/home-controllers.dart';
import '../wedgets/colors.dart';
import 'ProductDetails.dart';

class FavoritesPage extends StatelessWidget {
  FavoritesPage({super.key});

  final HomeController homeController = Get.put(HomeController());
  final CartController cartController = Get.put(CartController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: c4,
      appBar: AppBar(
        backgroundColor: c4,
        title: Text('المفضلة', style: TextStyle(fontFamily: f2, color: c1, fontSize: 30)),
      ),
      body: GetBuilder<CartController>(
        builder: (_) {
          return cartController.favList.isEmpty
              ? Center(
            child: Text(
              'No items in favorites',
              style: TextStyle(fontSize: 18, color: Colors.grey),
            ),
          )
              : ListView.builder(
            padding: EdgeInsets.all(12),
            itemCount: cartController.favList.length,
            itemBuilder: (context, i) {
              Product product = cartController.getProductById(
                int.parse(cartController.favList[i]),
              )! as Product;

              return InkWell(
                onTap: () {
                  cartController.indexOfProduct=product.id!-1;
                  Get.to(() => ProductDetails());
                },
                child: Card(
                  color: c33,
                  elevation: 5,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                  margin: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
                  child: Padding(
                    padding: const EdgeInsets.all(10),
                    child: Row(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: Image.network(
                            '$baseUrl/${product.image}',
                            fit: BoxFit.cover,
                            width: 130,
                            height: 200,
                            errorBuilder: (context, error, stackTrace) => Icon(
                              Icons.broken_image,
                              size: 130,
                              color: Colors.grey[400],
                            ),
                          ),
                        ),
                        SizedBox(width: 16),

                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                product.name ?? 'اسم المنتج',
                                style: TextStyle(fontSize: 22, fontFamily: f2, color: c1),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                              SizedBox(height: 10),

                              Align(
                                alignment: Alignment.centerRight,
                                child: IconButton(
                                  onPressed: () {
                                      cartController.deleteItemF(i) ;},
                                  icon: Icon(Icons.delete, color: c1),
                                ),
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
