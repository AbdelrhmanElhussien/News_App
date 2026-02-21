import 'package:flutter/material.dart';
import 'package:newsapp/AppScreens/home_screen/category/Widegt/errorWidegt.dart';
import 'package:newsapp/AppScreens/home_screen/category/Widegt/mainLoading.dart';
import 'package:newsapp/AppScreens/home_screen/category/category_details/sourceWidget/sourceWidget.dart';
import 'package:newsapp/AppScreens/home_screen/category/category_details/source_View_model.dart';
import 'package:newsapp/api/dio/dioManager.dart';
import 'package:newsapp/api/http/api_manager.dart';
import 'package:newsapp/model/category.dart';
import 'package:newsapp/model/sources_response.dart';
import 'package:newsapp/provider/appThemeProvider.dart';
import 'package:provider/provider.dart';

class categoryDetailes extends StatefulWidget {
  static const String routeName = 'categoryDetailes';
  final category? categoryObj;
   categoryDetailes({super.key ,this.categoryObj });

  @override
  State<categoryDetailes> createState() => _categoryDetailesState();
}

class _categoryDetailesState extends State<categoryDetailes> {
  SourceViewModel viewModel = SourceViewModel();
  bool _isSearching = false;
  final TextEditingController _searcheController  = TextEditingController();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    viewModel.getSources(widget.categoryObj?.id??'');
  }
  @override
  void dispose() {
    // TODO: implement dispose
    _searcheController.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {

    var themeProvider = Provider.of<appThemeProvider>(context);
    return Scaffold(
      body:FutureBuilder<SourcesResponse>(
          future: ApiManager.getsources(widget.categoryObj?.id??''),
          builder: (context, snapshot) {
            if(snapshot.connectionState == ConnectionState.waiting){
              return MainLoading();
            }else if(snapshot.hasError){
              errorWidegt(
                Buttonfun: () {
                  ApiManager.getsources(widget.categoryObj?.id??'');
                setState(() {

                });
                  },
                errorMassage:snapshot.data?.massage??'',
              );
            }
            if(snapshot.data?.status != 'ok'){
              errorWidegt(
                Buttonfun: () {
                  ApiManager.getsources(widget.categoryObj?.id??'');setState(() {

                  });
                },
                errorMassage:snapshot.data?.massage??'',
              );
            }
            var sourceList = snapshot.data?.sources??[];
            return sourcewidget(sourceList: sourceList);
          },
      )
    );
  }
}
/*
* FutureBuilder<SourcesResponse>(
          future: ApiManager.getsources(widget.categoryObj?.id??''),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return MainLoading();
            } else if (snapshot.hasError) {
              return errorWidegt(
                errorMassage: 'Somthing Went Wrong',
                Buttonfun: () {
                  ApiManager.getsources(widget.categoryObj?.id??'');
                  setState(() {});
                },
              );
            }

            ///todo: server => response => error
            if (snapshot.data?.status != 'ok') {
              return errorWidegt(
                errorMassage: 'Somthing Went Wrong',
                Buttonfun: () {
                  ApiManager.getsources(widget.categoryObj?.id??'');
                  setState(() {});
                },
              );
            }

            ///todo: server => response => success
            var sourceList = snapshot.data?.sources??[] ;

              return sourcewidget(sourceList: sourceList);

          },
        ),*/
/*
* Column(
              children: [
                Text(
                  "Somthing Went Wrong",
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                ElevatedButton(
                  onPressed: () {
                    ApiManager.getsources();
                    setState(() {

                    });
                  },
                  child: Text(
                    'Try agin',
                    style: Theme.of(context).textTheme.titleSmall,
                  ),
                ),
              ],
            );*/
/*
* */