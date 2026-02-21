import 'package:flutter/material.dart';
import 'package:newsapp/AppScreens/home_screen/category/Widegt/customeSearchWidget.dart';
import 'package:newsapp/AppScreens/home_screen/category/categoryFragment/category_fregment.dart';
import 'package:newsapp/AppScreens/home_screen/category/category_details/category_detailes.dart';
import 'package:newsapp/AppScreens/home_screen/darwer/homeDrawer.dart';
import 'package:newsapp/app_Utils/app_colors.dart';
import 'package:newsapp/l10n/app_localizations.dart';
import 'package:newsapp/model/category.dart';
import 'package:newsapp/provider/appThemeProvider.dart';
import 'package:provider/provider.dart';

class home_screen extends StatefulWidget {
  home_screen({super.key});
  static const String routName = 'home_screen';

  @override
  State<home_screen> createState() => _home_screenState();
}

class _home_screenState extends State<home_screen> {
  List<category> categoryList =[];
  bool _isSearching = false;
  final TextEditingController _searcheController  = TextEditingController();

  @override
  void dispose() {
    // TODO: implement dispose
    _searcheController.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;
    var themeProvider = Provider.of<appThemeProvider>(context);

    categoryList = category.getCategoriesList(false , context);
    return Scaffold(
        drawerScrimColor: app_colors.mainTextinDark,
        drawer: Drawer(
          child: home_drawer(onDrawerItemClick:onDrawerItemClick ,),
        ),
        appBar: AppBar(
          title:_isSearching? Customesearchwidget(searcheController: _searcheController): Text(
             selectedCategory==null? AppLocalizations.of(context)!.home:selectedCategory!.tilte,
              style:Theme.of(context).textTheme.titleMedium

          ),
          centerTitle: true,
          actions: [
            if (!_isSearching)
              IconButton(
                icon: const Icon(Icons.search),
                onPressed: () {
                  setState(() {
                    _isSearching = true;
                  });
                },
              ),
            if (_isSearching && _searcheController.text.isEmpty)
              IconButton(
                icon: const Icon(Icons.clear),
                onPressed: () {
                  setState(() {
                    _isSearching = false;
                    _searcheController.clear();
                  });
                },
              ),
          ],
        ),
      body:selectedCategory == null
          ?CategoryFregment(onCategoryItemClick:onCategoryItemClick ,)
          :categoryDetailes(categoryObj:selectedCategory! ,)
    );
  }

  category? selectedCategory;
  void onCategoryItemClick(category newSelectedCategory ){
   setState(() {
     selectedCategory = newSelectedCategory;
   });
  }

  void onDrawerItemClick(){
    selectedCategory = null;
    Navigator.pop(context);
    setState(() {

    });
  }
}
