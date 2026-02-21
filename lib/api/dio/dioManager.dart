import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:newsapp/api/api_EndPoints.dart';
import 'package:newsapp/api/api_const.dart';
import 'package:newsapp/api/dio/dioInterceptor.dart';
import 'package:newsapp/model/news_respons.dart';
import 'package:newsapp/model/sources_response.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

class Diomanager {
   final Dio dio = Dio(
      BaseOptions(
        baseUrl: 'https://newsapi.org/',
        // headers: {'x-Api-key':ApiConst.apiKey},
        connectTimeout: Duration(seconds: 5),
        receiveTimeout: Duration(seconds: 5),
      ),
  );
  // interceptors.add(PrettyDioLogger(
  //     requestHeader: true,
  //     requestBody: true,
  //     responseBody: true,
  //     responseHeader: false,
  //     error: true,
  //
  // )

  Diomanager(){
    dio.interceptors.add(DioInterceptor());
    dio.interceptors.add(
        PrettyDioLogger(
          request:true ,
          requestBody:true ,
          requestHeader: true,
          responseBody:true ,
          responseHeader: true,
          error:true ,
        )
    );
  }
  /* https://newsapi.org/v2/top-headlines/sources?apiKey=086d58a2697147de9d5f5c8c37203886*/
   Future<SourcesResponse> getSources(String categoryId) async {
    try {
      var response = await dio.get(
        ApiEndpoints.sourceEndPoint,
        queryParameters: {'category': categoryId},
      );
      var json = response.data;
      return SourcesResponse.fromJson(json);
    } catch (e) {
      rethrow;
    }
  }
  /*
https://newsapi.org/v2/everything?apiKey=086d58a2697147de9d5f5c8c37203886  * */
   Future<NewsRespons>getNews(String sourceId , {int page = 1})async{
    try{
      var response =await dio.get(
          ApiEndpoints.everyThing,
          queryParameters: {
            'sources': sourceId,
            'pageSize': 10,
          });
      var json = response.data;
      return NewsRespons.fromJson(json);
    }catch(e){
      rethrow;
    }
  }
}
///  todo : baseOption =>تكرار
///  todo : baseOption =>تكرار
///  todo : baseOption =>تكرار
