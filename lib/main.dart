import 'package:flutter/material.dart';
import 'package:newsapp/AppScreens/home_screen/category/category_details/category_detailes.dart';
import 'package:newsapp/AppScreens/home_screen/category/categoryFragment/category_fregment.dart';
import 'package:newsapp/AppScreens/home_screen/category/home_screen.dart';
import 'package:newsapp/app_Utils/app_theme.dart';
import 'package:newsapp/provider/appThemeProvider.dart';
import 'package:newsapp/provider/langaugeProvider.dart';
import 'package:provider/provider.dart';

import 'l10n/app_localizations.dart';


void main() {
  runApp(MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => appThemeProvider(),),
        ChangeNotifierProvider(create: (context) => lang_Provider(),)
      ],
      child: const MyApp()));
}

class MyApp extends StatelessWidget {
   const MyApp({super.key});


  @override
  Widget build(BuildContext context) {
    var ThemeProvider =Provider.of<appThemeProvider>(context);
    var langaugeProvider =Provider.of<lang_Provider>(context);
    return MaterialApp(
      debugShowCheckedModeBanner: false,
       initialRoute:home_screen.routName,
      routes: {
        home_screen.routName:(context)=>home_screen(),
        categoryDetailes.routeName:(context)=>categoryDetailes(),
        CategoryFregment.routeName:(context)=>CategoryFregment(),
      },
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      locale: Locale(langaugeProvider.applanguage),
      theme: appTheme.lighteTheme,
      darkTheme: appTheme.DarkTheme,
      themeMode:ThemeProvider.appTheme ,
    );
  }
}

