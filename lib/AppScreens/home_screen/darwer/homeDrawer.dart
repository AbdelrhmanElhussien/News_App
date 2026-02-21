import 'package:flutter/material.dart';
import 'package:newsapp/AppScreens/home_screen/category/home_screen.dart';
import 'package:newsapp/AppScreens/home_screen/darwer/widget/langaugeWidget/languageWidget.dart';
import 'package:newsapp/AppScreens/home_screen/darwer/widget/themeWidget/themeWidget.dart';

import 'package:newsapp/app_Utils/app_assets.dart';
import 'package:newsapp/app_Utils/app_style.dart';
import 'package:newsapp/l10n/app_localizations.dart';
import 'package:newsapp/provider/appThemeProvider.dart';
import 'package:provider/provider.dart';

class home_drawer extends StatefulWidget {
  final VoidCallback onDrawerItemClick;
  const home_drawer({super.key , required this.onDrawerItemClick});

  @override
  State<home_drawer> createState() => _home_drawerState();
}

class _home_drawerState extends State<home_drawer> {
  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;
    var themeProvider = Provider.of<appThemeProvider>(context);
    return Scaffold(
      body: Column(
        spacing: 15,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.asset(app_assets.homeDrawerCard),
          GestureDetector(
            onTap: () {
                ///todo:calling function
              widget.onDrawerItemClick();
            },
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: size.width * 0.02),
              child: Row(
                spacing: 10,
                children: [
                  Image.asset(app_assets.homeIcon),
                  Text(
                    AppLocalizations.of(context)!.go_to_home,
                    style:themeProvider.isDark()?app_style.mediuem24White:app_style.mediuem24Black,
                  ),
                ],

              ),
            ),
          ),
          Divider(indent: 8, endIndent: 50),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: size.width * 0.02),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  spacing: 10,
                  children: [
                    Image.asset(app_assets.themIcon, color: themeProvider.isDark()?Colors.white:Colors.black,),
                    Text(
                      AppLocalizations.of(context)!.theme,
                      style:themeProvider.isDark()?app_style.mediuem24White:app_style.mediuem24Black,
                    ),
                  ],
                ),
                themeWidget(),
              ],
            ),
          ),
          Divider(indent: 8, endIndent: 50),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: size.width * 0.02),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  spacing: 10,
                  children: [
                    Image.asset(app_assets.langaugeIcon, color: themeProvider.isDark()?Colors.white:Colors.black,),
                    Text(
                      AppLocalizations.of(context)!.langauge,
                      style:themeProvider.isDark()?app_style.mediuem24White:app_style.mediuem24Black,
                    ),

                  ],
                ),
                languageWidget()
              ],
            ),
          ),
        ],
      ),
    );
  }
}
