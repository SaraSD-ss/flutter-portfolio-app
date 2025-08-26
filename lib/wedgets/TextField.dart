 import 'package:flutter/cupertino.dart';
 import 'package:flutter/material.dart';
 import 'package:store2025/layouts/register.dart';
 class MyTextField extends StatelessWidget {
  MyTextField ({super.key,required this.xhintText, required this.xobscureText, required this.xTextInputType});
   @override
   TextEditingController fPassword =TextEditingController();
   final bool xobscureText;
   final TextInputType xTextInputType;
   final String xhintText;
  Widget build(BuildContext context) {
   return
TextField(
       obscureText: xobscureText,
       decoration: InputDecoration(
       border: OutlineInputBorder(
       borderRadius: BorderRadius.circular(30),
       borderSide: BorderSide(color: Colors.black,width: 2)
       ),
         fillColor: Colors.white,
           hintText: xhintText,
          suffixIcon: Icon(Icons.visibility_off,color: Colors.grey,),
       enabledBorder: OutlineInputBorder( borderSide: Divider.createBorderSide(context)),//حدود
          focusedBorder:   OutlineInputBorder(borderSide: BorderSide(color: Colors.grey)),
          filled: true,//for color on pressing
         contentPadding: const EdgeInsets.all(8),
         prefixIcon: Icon(Icons.home)
       ),
         controller: fPassword,
         keyboardType: xTextInputType,
);



  }}