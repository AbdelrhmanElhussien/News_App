import 'package:flutter/widgets.dart';

class lang_Provider extends ChangeNotifier{
  String applanguage = 'en';
  void changeLangauge(String newLang){
    if(applanguage == newLang){
      return;
    }
    applanguage = newLang;
    notifyListeners();
  }
}