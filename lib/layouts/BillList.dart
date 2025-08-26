import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:store2025/controller/bill-contreoller.dart';
import 'billDetailsPage.dart';
import '../controller/home-controllers.dart';
import '../models/Bills.dart';
import '../wedgets/colors.dart';


class BillList extends StatelessWidget {
  final BillsController billsController = Get.put(BillsController());
  final HomeController homeController = Get.put(HomeController());


  BillList({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: c4,
      appBar: AppBar(
        backgroundColor: c4,
        title: const Text(
          'الطلبات',
          style: TextStyle(
            fontFamily: f2,
            color: c1,
            fontSize: 28,
            fontWeight: FontWeight.bold,
          ),
        ),
        elevation: 0,
      ),
      body: GetBuilder<BillsController>(
        builder: (_) => ListView.builder(
          itemCount: billsController.billsList.length,
          itemBuilder: (context, i) {
            Bills bill = billsController.billsList[i];
            String formattedDate = DateFormat('dd/MM/yyyy').format(DateTime.parse(bill.createdAt!));
            return InkWell(
              onTap: () {
                // Navigate to details if needed.
              },
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15),
                    color: c3,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.1),
                        spreadRadius: 2,
                        blurRadius: 8,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Row(

                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            const Icon(Icons.receipt_long, color: c1, size: 28),
                            const SizedBox(width: 10),
                            Text(
                              'رقم الفاتورة: ${bill.id}',
                              style: const TextStyle(
                                fontFamily: f2,
                                color: c1,
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 6),
                        Text(
                          'الاجمالي: ${bill.total}',
                          style: const TextStyle(
                            fontFamily: f2,
                            color: Colors.green,
                            fontSize: 18,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          'حالة الطلبية: ${billsController.getState(bill.state)}',
                          style: TextStyle(
                            fontFamily: f2,
                            color: Colors.grey[800],
                            fontSize: 18,
                          ),
                        ),
                        const SizedBox(height: 6),

                            Text(
                              'التاريخ: $formattedDate', // عرض التاريخ بتنسيق مختصر
                              style: TextStyle(
                                color: Colors.grey[700],
                                fontSize: 16,
                                fontFamily: f2,
                              ),
                            ),


                        const SizedBox(height: 12),
                        Center(
                          child: ElevatedButton(
                            onPressed: () async {
                            await  billsController.getBillDetails(bill.id);
                              Get.to(BilldetailsPage());
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: c1,
                              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                            child: const Text(
                              'عرض التفاصيل',
                              style: TextStyle(
                                color: c5,
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),

                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
      bottomNavigationBar: GetBuilder<HomeController>(
        builder: (_) => CurvedNavigationBar(
          backgroundColor: c4,
          color: c1,
          buttonBackgroundColor: c4,
          height: 60,
          index: homeController.currentIndex,
          animationDuration: const Duration(milliseconds: 300),
          onTap: (index) {
            homeController.setCurrentIndex(index);
          },
          items: [
            const Icon(Icons.home, size: 30, color: c3),
            const Icon(Icons.add_chart_outlined, size: 30, color: c3),
            const Icon(Icons.favorite, size: 30, color: c3),
            const Icon(Icons.shopping_cart, size: 30, color: c3),
          ],
        ),
      ),
    );
  }
}
