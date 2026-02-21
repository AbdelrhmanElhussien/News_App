import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:newsapp/AppScreens/home_screen/category/categoryFragment/categoryItem.dart';
import 'package:newsapp/AppScreens/home_screen/darwer/homeDrawer.dart';
import 'package:newsapp/app_Utils/app_colors.dart';
import 'package:newsapp/l10n/app_localizations.dart';
import 'package:newsapp/model/category.dart';
import 'package:newsapp/provider/appThemeProvider.dart';
import 'package:provider/provider.dart';

typedef OnCategoryItemClick = void Function(category);

class CategoryFregment extends StatefulWidget {
  static const String routeName = 'CategoryFregment';
  OnCategoryItemClick? onCategoryItemClick;
   CategoryFregment({super.key , this.onCategoryItemClick });

  @override
  State<CategoryFregment> createState() => _CategoryFregmentState();
}

class _CategoryFregmentState extends State<CategoryFregment> {
  List<category> categoryList = [];

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;
    var themeProvider = Provider.of<appThemeProvider>(context);

    categoryList = category.getCategoriesList(false, context);
    return
      Scaffold(
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: size.width * 0.015),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Good Morning\n Here is Some News For You",
                style: Theme.of(context).textTheme.titleLarge,
              ),
              ListView.separated(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),

                /// stop scroll in Listview
                itemBuilder: (context, index) {
                  return GestureDetector(
                    onTap: () {
                       widget.onCategoryItemClick?.call(categoryList[index]);
                       setState(() {

                       });
                       print('asasas');
                    },
                    child: categoryitem(
                      catgoryObj: categoryList[index],
                      index: index,
                    ),
                  );
                },
                separatorBuilder: (context, index) {
                  return SizedBox(height: size.height * 0.02);
                },
                itemCount: categoryList.length,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
