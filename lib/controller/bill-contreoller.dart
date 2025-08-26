import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart'as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:store2025/constants.dart';

import '../models/BillDetails.dart';
import '../models/Bills.dart';
class BillsController extends GetxController{
List<Bills>billsList=[];
List<BillDetails>billDetailsList=[];
String token = "";
late SharedPreferences pref;

@override
  Future<void> onInit() async {
    // TODO: implement onInit
    super.onInit();
    pref=await SharedPreferences.getInstance();
    getAllBills();
  }

Future<void> getAllBills() async {
  token = pref.getString("token") ?? "";
  final response = await http.post(
      Uri.parse(getAllBillsUrl),
      headers: {
        "Content-Type": "application/json",
        "Authorization": token
      },
      body: jsonEncode({"username": pref.getString('username') ?? "5555"})
  );

  if (response.statusCode == 200) {
    List<dynamic> list = jsonDecode(response.body);
    billsList = list.map((e) => Bills.fromJson(e)).toList();
    update();
  } else {
  }
}


getState(int? state) {
  String s= "";
  switch(state){
    case 0:s="معلقة ";break;
    case 1:s="مقبولة ";break;
    case 2:s="مرفوضة ";break;
    case 3:s="تم التسليم ";break;
  }
  return s;
  }

  Future<void> getBillDetails(int? id) async {

  billDetailsList.clear();
    token = pref.getString("token") ?? "";
    final response = await http.post(
        Uri.parse(getBillDetailsUrl),
        headers: {
          "Content-Type": "application/json",
          "Authorization": token
        },
        body: jsonEncode({"billId": id})
    );

    if (response.statusCode == 200) {
      List<dynamic> list = jsonDecode(response.body)['results'];
      billDetailsList = list.map((e) => BillDetails.fromJson(e)).toList();
      update();
    } else {
      print(response.body);
    }

  }

}