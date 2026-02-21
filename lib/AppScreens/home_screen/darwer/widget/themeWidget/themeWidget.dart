import 'package:flutter/material.dart';
import 'package:newsapp/AppScreens/home_screen/darwer/widget/themeWidget/themeBottomSheet.dart';
import 'package:newsapp/app_Utils/app_style.dart';

import 'package:newsapp/l10n/app_localizations.dart';
import 'package:newsapp/provider/appThemeProvider.dart';
import 'package:provider/provider.dart';

class themeWidget extends StatelessWidget {
  const themeWidget({super.key});

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;
    var themeProvider = Provider.of<appThemeProvider>(context);
    return Container(
      padding: EdgeInsets.symmetric(vertical: size.height*0.001,horizontal: size.width*0.04),
      width: size.width*0.5,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Theme.of(context).dividerColor , width: 2),
      ),
      child: Row(
        children: [
          Text(
            AppLocalizations.of(context)!.dark,
            style: themeProvider.isDark()?app_style.mediuem24White:app_style.mediuem24Black,
          ),
        Spacer(),
        IconButton(
            onPressed: (){
            return  showthemeBottomSheet(context);
            },
            icon: Icon(Icons.arrow_drop_down_rounded , color: Theme.of(context).dividerColor,size: 35,)
        )
        ],
      ),
    );
  }
  void showthemeBottomSheet(BuildContext context){
    showModalBottomSheet(
        context: context,
        builder: (context) => Themebottomsheet(),
    );
  }
}
