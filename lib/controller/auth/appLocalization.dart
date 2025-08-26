import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class AppLocalizations {
  final Locale? locale;

  AppLocalizations({this.locale});

  // Fetch the correct instance of AppLocalizations using the BuildContext
  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  // Add a map or method for translations
  Map<String, String> _localizedStrings = {
    'hello': 'Hello', // for English
    'goodbye': 'Goodbye',
    // Add more key-value pairs for different translations
  };

  Future loadJsonLanguage() async{
    String jsonString = await rootBundle.loadString("assets/lang/${locale!.languageCode}.json");

    Map<String,dynamic> jsonMap =jsonDecode(jsonString);
    _localizedStrings = jsonMap.map((key, value) => MapEntry(key, value.toString()));
  }


  // Get translated text by key
  String translate(String key) {
    return _localizedStrings[key] ?? key;
  }

}
//class _AppLocalizationDelegate extends LocalizationsDelegate<AppLocalizations>
