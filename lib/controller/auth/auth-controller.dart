import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:store2025/constants.dart';
import 'package:store2025/layouts/Home.dart';
class AuthController extends GetxController{


late SharedPreferences pref;

@override
Future<void> onInit() async {
  super.onInit();
  pref=await SharedPreferences.getInstance();
}
  Future<void> login({required String username ,required String password}) async {
    final response=await http.post(Uri.parse(loginUrl),

        headers: {
"Content-Type":"application/json"
        },
      body: jsonEncode({
      "username":username,
        "password":password
      })
        );

if(response.statusCode==200){
  final res=jsonDecode(response.body);
  String token=res["accessToken"];
  pref.setString("token", token);
  pref.setString('username', username);
  Get.to(Home());
}

  }
  Future<void> register({required String username ,required String password,required String city,required String fullName, required String address}) async {
    final response=await http.post(Uri.parse(registerUrl),

        headers: {
"Content-Type":"application/json"
        },
      body: jsonEncode({
      "username":username,
      "fullName":fullName,
      "city":city,
      "address":address,
        "password":password
      })
        );

if(response.statusCode==200) {
  final res = jsonDecode(response.body);
  if (res['massage'] == 'welcome') {
    print("welcome");
    login(username: username, password: password);
  }
  else {
    print("error");
  }
}
  else{
  print(response.body);


}

  }

}