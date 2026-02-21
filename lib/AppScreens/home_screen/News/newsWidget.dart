import 'package:flutter/material.dart';
import 'package:newsapp/AppScreens/home_screen/News/newsItem.dart';
import 'package:newsapp/AppScreens/home_screen/category/Widegt/errorWidegt.dart';
import 'package:newsapp/AppScreens/home_screen/category/Widegt/mainLoading.dart';
import 'package:newsapp/api/http/api_manager.dart';
import 'package:newsapp/api/dio/dioManager.dart';
import 'package:newsapp/app_Utils/app_style.dart';
import 'package:newsapp/model/news_respons.dart';
import 'package:newsapp/model/sources_response.dart';

class newswidget extends StatefulWidget {
   newswidget({super.key , required this.source});
   final Source source;

  @override
  State<newswidget> createState() => _newswidgetState();
}

class _newswidgetState extends State<newswidget> {
  @override
  Widget build(BuildContext context) {
    return FutureBuilder<NewsRespons>(
        future: ApiManager.getNewsBySourceId(widget.source?.id??''),
        builder: (context, snapshot) {
          if(snapshot.connectionState == ConnectionState.waiting){
            return MainLoading();
          }
          if(snapshot.hasError){
            return errorWidegt(
                errorMassage: "SomeThing Went Wrong", 
                Buttonfun: (){
                  ApiManager.getNewsBySourceId(widget.source?.id??'');
                  setState(() {
                    
                  });
                }
            );
          }
          if(snapshot.data!.status == 'error'){
            return errorWidegt(
                errorMassage: snapshot.data!.massage!,
                Buttonfun: (){
                  ApiManager.getNewsBySourceId(widget.source?.id??'');
                  setState(() {

                  });
                }
            );
          }
          var newsList = snapshot.data?.articles??[];
          if(newsList.isEmpty){
            return Center(
              child: Text("No News Item Found",style: app_style.mediuem24White,),
            );
          }else{
            return ListView.builder(
              itemBuilder:(context, index) {
                return newsItem(news: newsList[index],);
              } ,
              itemCount: newsList.length,
            ) ;
          }

        },
    );
  }
}
