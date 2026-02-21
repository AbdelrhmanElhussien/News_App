import 'package:flutter/material.dart';
import 'package:newsapp/app_Utils/app_colors.dart';
import 'package:newsapp/app_Utils/app_style.dart';
import 'package:newsapp/l10n/app_localizations.dart';
import 'package:newsapp/model/category.dart';
import 'package:newsapp/provider/appThemeProvider.dart';
import 'package:newsapp/provider/langaugeProvider.dart';
import 'package:provider/provider.dart';

class categoryitem extends StatelessWidget {
  final category catgoryObj;
  final int index;
  const categoryitem({super.key, required this.catgoryObj , required this.index});

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;
    var themeProvider  = Provider.of<appThemeProvider>(context);
    var languageProvider =Provider.of<lang_Provider>(context);
    return Container(
      padding: EdgeInsets.symmetric(vertical:size.height*0.05 ,horizontal: size.width*0.08),
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        image:DecorationImage(image: AssetImage(catgoryObj.image ),fit: BoxFit.fill),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.transparent),
      ),
      child: Row(
        mainAxisAlignment: (index%2==0)
            ?MainAxisAlignment.end
            :MainAxisAlignment.start,
        children:[
          Column(
            spacing: 30,
          children: [
            Text(catgoryObj.tilte , style: themeProvider.isDark()?app_style.large24Black:app_style.large24Black),
            Container(

              padding:(index%2==0)? EdgeInsets.only(left: size.width*0.05):EdgeInsets.only(right: size.width*0.05),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(84),
                color: app_colors.Gray
              ),
              child:(index%2==0)
                  ? Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  spacing: 25,
                  children: [
                    Text(AppLocalizations.of(context)!.view_all , style: Theme.of(context).textTheme.titleMedium,),
                    CircleAvatar(
                      radius: 25,
                      backgroundColor: Colors.black,
                      child :Icon(Icons.arrow_forward_ios , color: Colors.white,size: 25,),
                    )
                  ]
              )
                  : Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            spacing: 25,
            children: [
              CircleAvatar(
                radius: 25,
                backgroundColor: Colors.black,
                child :Icon(Icons.arrow_back_ios , color: Colors.white,size: 25,),
              ),
            Text(AppLocalizations.of(context)!.view_all , style: Theme.of(context).textTheme.titleMedium,),

    ]
    ),
    )

          ],
          ),
        ]
      ),
    );
  }
}
