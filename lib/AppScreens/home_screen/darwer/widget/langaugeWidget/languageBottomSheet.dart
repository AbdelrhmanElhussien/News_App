import 'package:flutter/material.dart';
import 'package:newsapp/app_Utils/app_style.dart';
import 'package:newsapp/l10n/app_localizations.dart';
import 'package:newsapp/provider/appThemeProvider.dart';
import 'package:newsapp/provider/langaugeProvider.dart';
import 'package:provider/provider.dart';


class languageBottomSheet extends StatefulWidget {
  const languageBottomSheet({super.key});

  @override
  State<languageBottomSheet> createState() => _languageBottomSheetState();
}

class _languageBottomSheetState extends State<languageBottomSheet> {
  @override
  Widget build(BuildContext context) {
    var iconCheck = Icons.check_box;
    var langprovider = Provider.of<lang_Provider>(context);
    var size = MediaQuery.of(context).size;

    return Padding(
      padding:EdgeInsets.symmetric(vertical: size.height*0.04 , horizontal: size.width*0.04),
      child: Column(
        spacing:size.height*0.04 ,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          InkWell(
            ///todo : change Language to English;
              onTap: (){
                langprovider.changeLangauge('en');
              },
              child:langprovider.applanguage == ('en')
                  ?getSelectedWidget(theme: AppLocalizations.of(context)!.english)
                  :getUnSelectedWidget(theme: AppLocalizations.of(context)!.english)
          ),
          InkWell(
            ///todo : change Language to Arabic;
              onTap: (){
                langprovider.changeLangauge('ar');
              },
              child: langprovider.applanguage == ('ar')
                  ?getSelectedWidget(theme: AppLocalizations.of(context)!.arabic)
                  :getUnSelectedWidget(theme: AppLocalizations.of(context)!.arabic)
          ),
        ],
      ),
    );
  }
  Widget getSelectedWidget({required String theme}){
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(theme,style: app_style.bold20Black,),
        Icon(Icons.check_box),
      ],
    );
  }
  Widget getUnSelectedWidget({required String theme}){
    return Text(theme , style: app_style.bold20Black,);
  }
}