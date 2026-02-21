import 'package:flutter/material.dart';
import 'package:newsapp/app_Utils/app_style.dart';
import 'package:newsapp/l10n/app_localizations.dart';
import 'package:newsapp/provider/appThemeProvider.dart';
import 'package:provider/provider.dart';

class Themebottomsheet extends StatelessWidget {
  const Themebottomsheet({super.key});

  @override
  Widget build(BuildContext context) {
    var themeprovider = Provider.of<appThemeProvider>(context);
    var size = MediaQuery.of(context).size;
    return Padding(
      padding:EdgeInsets.symmetric(vertical: size.height*0.04 , horizontal: size.width*0.04),
      child: Column(
        spacing:size.height*0.04 ,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          InkWell(
            ///todo : change Theme to dark;
              onTap: (){
                themeprovider.appTheme =  ThemeMode.dark;
              },
              child:themeprovider.appTheme==ThemeMode.dark?
              getSelectedWidget(theme: AppLocalizations.of(context)!.dark,context: context)
                  : getUnSelectedWidget(theme: AppLocalizations.of(context)!.dark, context: context)
          ),
          InkWell(
            ///todo : change Theme to light;
              onTap: (){
                themeprovider.appTheme = ThemeMode.light;
              },
              child: themeprovider.appTheme == ThemeMode.light
                  ?getSelectedWidget(theme: AppLocalizations.of(context)!.light, context: context)
                  :getUnSelectedWidget(theme: AppLocalizations.of(context)!.light,context: context)
          ),
        ],
      ),
    );
  }
  Widget getSelectedWidget({required String theme , required BuildContext context}){

    var themeprovider = Provider.of<appThemeProvider>(context);
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(theme,style: themeprovider.isDark() ?app_style.bold20Black:app_style.bold20White),
        Icon(Icons.check_box),
      ],
    );
  }
  Widget getUnSelectedWidget({required String theme , required BuildContext context}){
    var themeprovider = Provider.of<appThemeProvider>(context);
    return Text(theme,style: themeprovider.isDark() ?app_style.bold20Black:app_style.bold20White);
  }
}
