import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import "package:store2025/wedgets/colors.dart";

import '../controller/auth/auth-controller.dart';
import 'Home.dart';

class Register extends StatelessWidget {
  Register({super.key});

  final TextEditingController fusername = TextEditingController();
  final TextEditingController fPassword = TextEditingController();
  final TextEditingController ffullname = TextEditingController();
  final TextEditingController fcity = TextEditingController();
  final TextEditingController faddress = TextEditingController();
  final AuthController authcController = Get.put(AuthController());
  String? selectedCity;
  final List<String> cities = ['Aleppo', 'Damascus', 'Homs', 'Hama'];

  @override
  Widget build(BuildContext context) {
    var screenSize = MediaQuery.of(context).size;
    const h1 = 0.04;

    return Scaffold(
      backgroundColor: Color(0xFF9CB4CC),
      body: Container(
        height: screenSize.height,
        width: screenSize.width,
        child: Stack(
          children: [
            Positioned.fill(
              child: Image.asset(
                'assets/bg2.jpg',
                fit: BoxFit.cover,
              ),
            ),
            Positioned.fill(
              child: Container(
                color:  c1.withOpacity(0.6),
              ),
            ),
            SingleChildScrollView( // Make the column scrollable
              child: Column(
                mainAxisSize: MainAxisSize.min, // Adjust main axis size
                children: [
                  SizedBox(height: screenSize.height * 0.1),
                  Stack(
                    children: [
                      Positioned(
                        left: 0,
                        top: 0,
                        child: Text(
                          "WELCOME TO OUR LIBRARY \nPLEASE SIGN IN!",
                          style: TextStyle(
                            fontSize: 31,
                            color: c1, // اللون الأبيض للحدود
                            fontWeight: FontWeight.bold,
                            fontFamily: f1,
                          ),
                        ),
                      ),
                      Text(
                        "WELCOME TO OUR LIBRARY\nPLEASE SIGN IN!",
                        style: TextStyle(
                          fontSize: 30,
                          color: c5,
                          fontWeight: FontWeight.bold,
                          fontFamily: f1,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: screenSize.height * h1),
                  Padding(
                    padding: const EdgeInsets.all(10.0),
                    child: TextField(
                      controller: fusername,
                      decoration: InputDecoration(
                        border: OutlineInputBorder(),
                        hintText: 'Enter your phone number',
                        fillColor: c5,
                        suffixIcon: Icon(Icons.check, color: Colors.grey),
                        enabledBorder: OutlineInputBorder(
                          borderSide: Divider.createBorderSide(context),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: Colors.grey),
                        ),
                        filled: true,
                        contentPadding: const EdgeInsets.all(8),
                        prefixIcon: Icon(Icons.person),
                      ),
                      keyboardType: TextInputType.phone,
                      inputFormatters: [
                        FilteringTextInputFormatter.allow(RegExp(r'^[0-9]*$')),
                        LengthLimitingTextInputFormatter(10),
                      ],
                      onChanged: (value) {
                        if (value.length == 10 && value.startsWith('09')) {
                          print('Valid number: $value');
                        } else if (value.length == 10) {
                          print('Invalid number, it should start with 09');
                        }
                      },
                    ),
                  ),
                  SizedBox(height: screenSize.height * h1),
                  Padding(
                    padding: const EdgeInsets.all(10.0),
                    child: TextField(
                      decoration: InputDecoration(
                        fillColor: c5,
                        hintText: 'Enter your password',
                        suffixIcon: Icon(Icons.visibility_off, color: Colors.grey),
                        enabledBorder: OutlineInputBorder(
                          borderSide: Divider.createBorderSide(context),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: Colors.grey),
                        ),
                        filled: true,
                        contentPadding: const EdgeInsets.all(8),
                        prefixIcon: Icon(Icons.lock),
                      ),
                      controller: fPassword,
                      keyboardType: TextInputType.text,
                    ),
                  ),
                  SizedBox(height: screenSize.height * h1),
                  Padding(
                    padding: const EdgeInsets.all(10.0),
                    child: TextField(
                      decoration: InputDecoration(
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(30),
                          borderSide: BorderSide(color: Colors.black, width: 2),
                        ),
                        fillColor: c5,
                        hintText: 'Enter your full name',
                        suffixIcon: Icon(Icons.visibility_off, color: Colors.grey),
                        enabledBorder: OutlineInputBorder(
                          borderSide: Divider.createBorderSide(context),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: Colors.grey),
                        ),
                        filled: true,
                        contentPadding: const EdgeInsets.all(8),
                        prefixIcon: Icon(Icons.person_2),
                      ),
                      controller: ffullname,
                      keyboardType: TextInputType.text,
                    ),
                  ),
                  SizedBox(height: screenSize.height * h1),
                  Padding(
                    padding: const EdgeInsets.all(10.0),
                    child: DropdownButtonFormField<String>(
                      value: selectedCity,
                      decoration: InputDecoration(
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(30),
                          borderSide: BorderSide(color: Colors.black, width: 2),
                        ),
                        fillColor: c5,
                        hintText: 'Select your city',
                        enabledBorder: OutlineInputBorder(
                          borderSide: Divider.createBorderSide(context),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: Colors.grey),
                        ),
                        filled: true,
                        contentPadding: const EdgeInsets.all(8),
                        prefixIcon: Icon(Icons.location_city),
                      ),
                      items: cities.map((String city) {
                        return DropdownMenuItem<String>(
                          value: city,
                          child: Text(city),
                        );
                      }).toList(),
                      onChanged: (newValue) {
                        selectedCity = newValue;
                      },
                      hint: Text('Select your city'),
                    ),
                  ),
                  SizedBox(height: screenSize.height * h1),
                  Padding(
                    padding: const EdgeInsets.all(10.0),
                    child: TextField(
                      decoration: InputDecoration(
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(30),
                          borderSide: BorderSide(color: Colors.black, width: 2),
                        ),
                        fillColor: c5,
                        hintText: 'Enter your address',
                        suffixIcon: Icon(Icons.visibility_off, color: Colors.grey),
                        enabledBorder: OutlineInputBorder(
                          borderSide: Divider.createBorderSide(context),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: Colors.grey),
                        ),
                        filled: true,
                        contentPadding: const EdgeInsets.all(8),
                        prefixIcon: Icon(Icons.home),
                      ),
                      controller: faddress,
                      keyboardType: TextInputType.text,
                    ),
                  ),
                  SizedBox(height: screenSize.height * h1),
                  GestureDetector(
                    onTap: () {
                      authcController.register(
                        username: fusername.text,
                        password: fPassword.text,
                        address: faddress.text,
                        city: fcity.text,
                        fullName: ffullname.text,
                      );
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => Home()),
                      );
                    },
                    child: Container(
                      height: 60,
                      width: 200,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(30),
                        color: c5,
                      ),
                      child: Center(
                        child: Text(
                          "Sign in",
                          style: TextStyle(
                            fontSize: 20,
                            color: c1,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}