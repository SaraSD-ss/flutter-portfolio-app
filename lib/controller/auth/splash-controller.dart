
import 'dart:convert';

import 'package:get/get.dart';

import 'package:http/http.dart'as http;

import 'package:shared_preferences/shared_preferences.dart';
import 'package:store2025/constants.dart';
import 'package:store2025/layouts/Home.dart';

import '../../layouts/login.dart';
class SplashController extends GetxController{
  String token="" ;
  late SharedPreferences pref;
  @override
  Future<void> onInit() async {
    // TODO: implement onInit
    super.onInit();
    await checkLogin();
  }
  String result=" ";

  Future<void> checkLogin() async {
    SharedPreferences pref =await SharedPreferences.getInstance();
    token =pref.getString("token")??"-";
    await Future.delayed(Duration(seconds: 3));
    if(token=="-"){

      Get.to(Login());
    }
    else{
      bool stat= await checkToken(token);
      if(stat) {
        Get.to(Home());
      }
      else{
        Get.to(Login());
      }
    }
  }
  Future<bool> checkToken(String token) async {
    final response =await http.get(Uri.parse(checkTokenUrl),
        headers: {
          "Content-Type":"application/json",
          "Authorization":token
        }
    );
    if(response.statusCode==200){

      return true;
    }
    return false;}
  }