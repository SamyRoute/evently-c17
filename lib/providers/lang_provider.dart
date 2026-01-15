import 'package:flutter/material.dart';

class LangProvider extends ChangeNotifier {
  String currentLang = 'en';

  void changeLang(String lang) {
    currentLang = lang;
    notifyListeners();
    print("in changeLang ");
  }
}
