import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'layouts/splashScreen.dart';
void main(){
  runApp(MainApp());}
  class MainApp extends StatelessWidget {
     MainApp ({super.key});
     
    @override

    Widget build(BuildContext context) {
      return  GetMaterialApp(
        supportedLocales: [
          Locale("en",),
          Locale("ar",),
        ],

        localizationsDelegates: [
          //AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        localeResolutionCallback: (deviceLocale, supportedLocales) {
          for (var locale in supportedLocales) {
            if (locale.languageCode == deviceLocale?.languageCode) {
              return locale;
            }
          }
          return supportedLocales.first;
        },

        debugShowCheckedModeBanner: false,
        home:SplashScreen(),
      );

    }
  }


