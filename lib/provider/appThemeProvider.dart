
import 'package:flutter/material.dart';

class appThemeProvider extends ChangeNotifier{
ThemeMode appTheme = ThemeMode.dark;

void changeAppTheme(ThemeMode newThemeData){
  appTheme = newThemeData;
  if(appTheme == newThemeData){
    return;

  }
  notifyListeners();
}
bool isDark(){
  return appTheme == ThemeMode.dark;

}
}