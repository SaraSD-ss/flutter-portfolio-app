import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:store2025/controller/auth/auth-controller.dart';
import 'package:store2025/layouts/register.dart';
import "package:store2025/wedgets/colors.dart";

class Login extends StatelessWidget {
  Login({super.key});

  final TextEditingController fusername = TextEditingController();
  final TextEditingController fPassword = TextEditingController();
  final AuthController authController = Get.put(AuthController());
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  final ValueNotifier<bool> _isPasswordVisible = ValueNotifier<bool>(false);

  @override
  Widget build(BuildContext context) {
    var screenSize = MediaQuery.of(context).size;

    return Scaffold(
      body: Container(
        height: screenSize.height,
        width: screenSize.width,
        child: Stack(
          children: [
            // Background Image
            Positioned.fill(
              child: Image.asset(
                'assets/bg2.jpg',
                fit: BoxFit.cover,
              ),
            ),
            // Transparent Overlay
            Positioned.fill(
              child: Container(
                color: c1.withOpacity(0.6),
              ),
            ),
            // Content
            SafeArea(
              child: SingleChildScrollView(
                child: Center(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0),
                    child: Form(
                      key: _formKey,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SizedBox(height: MediaQuery.of(context).size.height * 0.1),
                          Text(
                            "WELCOME TO OUR LIBRARY\nPLEASE LOGIN!",
                            style: TextStyle(
                              fontSize: 30,
                              color: c4,
                              fontWeight: FontWeight.bold,
                              fontFamily: f2,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          SizedBox(height: MediaQuery.of(context).size.height * 0.09),
                          // Username TextField
                          Padding(
                            padding: const EdgeInsets.all(10.0),
                            child: TextFormField(
                              controller: fusername,
                              keyboardType: TextInputType.phone,
                              decoration: InputDecoration(
                                border: OutlineInputBorder(),
                                hintText: 'Enter your phone number',
                                fillColor: Colors.white,
                                filled: true,
                                prefixIcon: Icon(Icons.person, color: c4),
                                suffixIcon: Icon(Icons.check, color: Colors.grey),
                                enabledBorder: OutlineInputBorder(
                                  borderSide: BorderSide(color: Colors.grey),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderSide: BorderSide(color: c4),
                                ),
                                contentPadding: const EdgeInsets.all(8),
                              ),
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Please enter your phone number';
                                }
                                return null;
                              },
                            ),
                          ),
                          SizedBox(height: MediaQuery.of(context).size.height * 0.05),
                          // Password TextField
                          Padding(
                            padding: const EdgeInsets.all(10.0),
                            child: ValueListenableBuilder(
                              valueListenable: _isPasswordVisible,
                              builder: (context, isVisible, child) {
                                return TextFormField(
                                  controller: fPassword,
                                  obscureText: !isVisible,
                                  decoration: InputDecoration(
                                    border: OutlineInputBorder(),
                                    hintText: 'Enter your password',
                                    fillColor: Colors.white,
                                    filled: true,
                                    prefixIcon: Icon(Icons.lock, color: c5),
                                    suffixIcon: IconButton(
                                      icon: Icon(
                                        isVisible ? Icons.visibility : Icons.visibility_off,
                                        color: Colors.grey,
                                      ),
                                      onPressed: () {
                                        _isPasswordVisible.value = !isVisible;
                                      },
                                    ),
                                    enabledBorder: OutlineInputBorder(
                                      borderSide: BorderSide(color: Colors.grey),
                                    ),
                                    focusedBorder: OutlineInputBorder(
                                      borderSide: BorderSide(color: c5),
                                    ),
                                    contentPadding: const EdgeInsets.all(8),
                                  ),
                                  validator: (value) {
                                    if (value == null || value.isEmpty) {
                                      return 'Please enter your password';
                                    }
                                    return null;
                                  },
                                );
                              },
                            ),
                          ),
                          SizedBox(height: MediaQuery.of(context).size.height * 0.05),
                          // Sign In Button
                          GestureDetector(
                            onTap: () {
                              if (_formKey.currentState?.validate() ?? false) {
                                authController.login(
                                  username: fusername.text,
                                  password: fPassword.text,
                                );
                              }
                            },
                            child: Container(
                              height: 60,
                              width: 200,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(30),
                                gradient: LinearGradient(colors: [c5, c5]),
                              ),
                              child: Center(
                                child: Text(
                                  "Sign in",
                                  style: TextStyle(
                                    fontSize: 20,
                                    color: Colors.black,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          SizedBox(height: MediaQuery.of(context).size.height * 0.05),
                          // Registration Link
                          InkWell(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(builder: (context) => Register()),
                              );
                            },
                            child: Text(
                              "If you don't have an account",
                              style: TextStyle(color: c4, decoration: TextDecoration.underline),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
