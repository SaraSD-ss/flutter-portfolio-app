import 'package:carousel_slider/carousel_slider.dart';
import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:get/get.dart';
import 'package:store2025/constants.dart';
import 'package:store2025/controller/cart-controller.dart';
import 'package:store2025/controller/home-controllers.dart';
import '../controller/Product-view-controlller.dart';
import '../models/Category.dart';
import '../models/Product.dart';
import '../models/Company.dart';
import '../wedgets/colors.dart';
import 'ProductDetails.dart';

class Home extends StatelessWidget {
  Home({super.key});
  final HomeController homeController = Get.put(HomeController());
  final ProductViewController productViewController = Get.put(ProductViewController());
  final CartController cartController = Get.put(CartController());

  @override
  Widget build(BuildContext context) {
    Product? product = (homeController.productsList.isNotEmpty && cartController.indexOfProduct < homeController.productsList.length)
        ? homeController.productsList[cartController.indexOfProduct]
        : null;

    return Scaffold(
      backgroundColor: c4,
      appBar: AppBar(

        backgroundColor: c4,
        title: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Text('!أهلاً بك في المكتبة الالكترونية ', style: TextStyle(fontFamily: f2, color: c1,fontSize: 30)),
        ),
      ),
      body: Column(
        children: [
          // Search bar
          Padding(
            padding: const EdgeInsets.all(10.0),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Search...',
                prefixIcon: Icon(Icons.search, color: c1),
                filled: true,
                fillColor: Colors.white.withOpacity(0.8),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
              ),
              onChanged: (value) {
                homeController.searchProducts(value);
              },
            ),
          ),
          // Categories horizontally
          SizedBox(
            height: 100,
            child: GetBuilder<HomeController>(
              builder: (_) => ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: homeController.categoriesList.length,
                itemBuilder: (context, i) {
                  List<Category> list = homeController.categoriesList;
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8.0),
                    child: Column(
                      children: [
                        InkWell(
                          onTap: () {
                            productViewController.setText(list[i].name!);
                            productViewController.byCategory(homeController.productsList, list[i].id!);
                          },
                          child: Container(
                            width: 70,
                            height: 70,
                            decoration: BoxDecoration(borderRadius: BorderRadius.circular(10)),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(10),
                              child: Image.network(
                                '$baseUrl/${list[i].icon}',
                                width: 70,
                                height: 70,
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                        ),
                        SizedBox(height: 5),
                        Text(
                          list[i].name ?? 'none',
                          style: TextStyle(fontSize: 14, fontFamily: f2),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ),
          // Product carousel and companies list
          Expanded(
            child: Row(
              children: [
                // Carousel slider for products
                Expanded(
                  flex: 2,
                  child: GetBuilder<HomeController>(
                    builder: (_) {
                      List<Product> list = homeController.filteredProducts.isNotEmpty
                          ? homeController.filteredProducts
                          : homeController.productsList;

                      if (list.isEmpty) {
                        return Center(
                          child: Text(
                            "لا توجد منتجات لعرضها",
                            style: TextStyle(color: c1, fontSize: 16, fontFamily: f2),
                          ),
                        );
                      }

                      return CarouselSlider.builder(
                        itemCount: list.length,
                        itemBuilder: (context, index, realIndex) {
                          return GestureDetector(
                            onTap: () {
                              cartController.indexOfProduct = index;
                              cartController.amount = 1;
                              Get.to(ProductDetails());
                            },
                            child: Stack(
                              clipBehavior: Clip.none,
                              children: [
                                Positioned(
                                  bottom: 0,
                                  left: 0,
                                  right: 0,
                                  child: Container(
                                    height: MediaQuery.of(context).size.height * 0.50,
                                    decoration: BoxDecoration(
                                      color: c3,
                                      borderRadius: BorderRadius.circular(15),
                                    ),
                                    padding: EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                                    child: Column(
                                      mainAxisAlignment: MainAxisAlignment.end,
                                      crossAxisAlignment: CrossAxisAlignment.center,
                                      children: [
                                        Text(
                                          list[index].name ?? 'اسم المنتج',
                                          style: TextStyle(
                                              fontSize: 20,
                                              fontWeight: FontWeight.bold,
                                              color: c1,
                                              fontFamily: f2),
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          textAlign: TextAlign.center,
                                        ),
                                        SizedBox(height: 4),
                                        Text(
                                          '${list[index].price} ل.س',
                                          style: TextStyle(fontSize: 14, color: c1),
                                          textAlign: TextAlign.center,
                                        ),
                                        SizedBox(height: 8),
                                        Row(
                                          mainAxisAlignment: MainAxisAlignment.center,
                                          children: [
                                            IconButton(
                                              icon: Icon(Icons.favorite_border_rounded),
                                              color:c1,
                                              onPressed: () {
                                                cartController.addToFav(list[index].id);
                                              },
                                            ),
                                            IconButton(
                                              icon: Icon(Icons.add_shopping_cart_sharp),
                                              color: c1,
                                              onPressed: () {
                                                cartController.addToCart(list[index].id);
                                              },
                                            ),
                                          ],
                                        ),
                                        RatingBar.builder(
                                          initialRating: 4.0,
                                          minRating: 1,
                                          direction: Axis.horizontal,
                                          allowHalfRating: true,
                                          itemCount: 5,
                                          itemSize: 20,
                                          itemPadding: const EdgeInsets.symmetric(horizontal: 1.0),
                                          itemBuilder: (context, _) => const Icon(Icons.star, color: Colors.amber),
                                          onRatingUpdate: (rating) {
                                            print(rating);
                                          },
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                                Positioned(
                                  top: 0,
                                  left: 0,
                                  right: 0,
                                  child: Container(
                                    width: MediaQuery.of(context).size.width * 0.6,
                                    height: MediaQuery.of(context).size.height * 0.35,
                                    margin: const EdgeInsets.symmetric(horizontal: 10),
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(15),
                                      image: DecorationImage(
                                        image: NetworkImage('$baseUrl/${list[index].image}'),
                                        fit: BoxFit.cover,
                                      ),
                                      boxShadow: [
                                        BoxShadow(
                                          color: Colors.black.withOpacity(0.15),
                                          offset: Offset(0, 4),
                                          blurRadius: 8,
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                        options: CarouselOptions(
                          autoPlay: true,
                          aspectRatio: 0.6,
                          enlargeCenterPage: true,
                        ),
                      );
                    },
                  ),
                ),

                // Company list on the side
                Expanded(
                  flex: 1,
                  child: GetBuilder<HomeController>(
                    builder: (_) => ListView.builder(
                      itemCount: homeController.companiesList.length,
                      itemBuilder: (context, i) {
                        List<Company> list = homeController.companiesList;
                        return Padding(
                          padding: const EdgeInsets.symmetric(vertical: 10.0, horizontal: 15.0),
                          child: Column(
                            children: [
                              InkWell(
                                onTap: () {
                                  productViewController.setText(list[i].name!);
                                  productViewController.byCompany(homeController.productsList, list[i].id!);
                                },
                                child: CircleAvatar(
                                  radius: 25,
                                  child: ClipOval(
                                    child: Image.network(
                                      '$baseUrl/${list[i].logo}',
                                      width: 50,
                                      height: 50,
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),
                              ),
                              SizedBox(height: 8),
                              Text(
                                list[i].name ?? 'none',
                                style: TextStyle(fontSize: 16, fontFamily: f2),
                                overflow: TextOverflow.ellipsis,
                                textAlign: TextAlign.center,
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      // Bottom navigation bar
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
