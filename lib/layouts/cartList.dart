import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:store2025/models/Product.dart';
import '../constants.dart';
import '../controller/cart-controller.dart';
import '../controller/home-controllers.dart';
import '../wedgets/colors.dart';
import 'ProductDetails.dart';

class Cartlist extends StatelessWidget {
  Cartlist({super.key});
  final CartController cartController = Get.put(CartController());
  final HomeController homeController = Get.put(HomeController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: c4,
      appBar: AppBar(
        backgroundColor: c4,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'السلة',
              style: TextStyle(fontFamily: f2, color: c1, fontSize: 30),
            ),
            GetBuilder<CartController>(
              builder: (cartController) => Text(
                "Total: ${cartController.total.toStringAsFixed(2)}",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: c1),
              ),
            ),
          ],
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: GetBuilder<CartController>(
              builder: (_) => cartController.cartList.isEmpty
                  ? Center(
                child: Text(
                  'سلتك فارغة',
                  style: TextStyle(fontSize: 20, color: Colors.grey),
                ),
              )
                  : ListView.builder(
                padding: EdgeInsets.all(12),
                itemCount: cartController.cartList.length,
                itemBuilder: (context, i) {
                  Product product = cartController.getProductById(
                    int.parse(cartController.cartList[i].split(',').first),
                  )! as Product;
                  int amount = int.parse(cartController.cartList[i].split(",").last);
                  double subTotal = double.parse(product.price!) * amount;
            
                  return Card(
                    color: c33,
                    elevation: 5,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                    margin: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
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
                              errorBuilder: (context, error, stackTrace) => Icon(
                                Icons.broken_image,
                                size: 130,
                                color: Colors.grey[400],
                              ),
                            ),
                          ),
                          SizedBox(width: 16),
            
                          // Product Details
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  product.name ?? 'اسم المنتج',
                                  style: TextStyle(fontSize: 30, fontFamily: f2, color: c1),
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                SizedBox(height: 6),
                                Text(
                                  "Subtotal: ${subTotal.toStringAsFixed(2)}",
                                  style: TextStyle(fontSize: 16, color: Colors.green, fontFamily: f2),
                                ),
                                SizedBox(height: 6),
                                Text(
                                  "Quantity: $amount",
                                  style: TextStyle(fontSize: 14, color: Colors.grey[700], fontFamily: f2),
                                ),
                                SizedBox(height: 8),
            
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  children: [
                                    IconButton(
                                      onPressed: () => cartController.deleteItem(i),
                                      icon: Icon(Icons.delete, color:c1),
                                    ),
                                    IconButton(
                                      onPressed: () => cartController.incAmount(index: i),
                                      icon: Icon(Icons.add, color: c1),
                                    ),
                                    IconButton(
                                      onPressed: () => cartController.decAmount(index: i),
                                      icon: Icon(Icons.remove, color: c1),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
          ElevatedButton(
            onPressed: () async {
              await  cartController.sendBill();
              //ScaffoldMessenger.of(context).showSnackBar(
              //SnackBar(content: Text('تم تثبيت الطلبية بنجاح!')),
              // );
            },
            child: Text(
              'تثبيت الطلبية',
              style: TextStyle(fontSize: 18, fontFamily: f2),
            ),
            style: ElevatedButton.styleFrom(

              foregroundColor: Colors.white,
              backgroundColor:c1,
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
            ),

          ),
          SizedBox(height: 20,)
        ],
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
