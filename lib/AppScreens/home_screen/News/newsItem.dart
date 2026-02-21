import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:newsapp/AppScreens/home_screen/category/Widegt/mainLoading.dart';
import 'package:newsapp/app_Utils/app_style.dart';
import 'package:newsapp/model/news_respons.dart';
import 'package:timeago/timeago.dart' as timeago;

class newsItem extends StatelessWidget {
 final News news;
   newsItem({super.key ,  required this.news});

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;
    return Container(
      padding:EdgeInsets.symmetric(vertical: size.height*0.008 , horizontal: size.width*0.02 ) ,
      margin: EdgeInsets.symmetric(vertical: size.height*0.008 , horizontal: size.width*0.005),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: Theme.of(context).dividerColor,
          width: 2
        ),
      ),
      child: Column(
        spacing: 10,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: CachedNetworkImage(
              imageUrl: news.urlToImage??'',
              placeholder: (context, url) => MainLoading(),
              errorWidget: (context, url, error) => Icon(Icons.error),
            ),
          ),
          Text(news.title??'' , style: Theme.of(context).textTheme.titleSmall,),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,

               children: [
                 Expanded(child: Text(news.author??'' , style: app_style.mediuem12lighte,)),
                 Text(news.publishedAt??'' , style: app_style.mediuem12lighte,),
               ],
          )

        ],
      ),
    );
  }
}
