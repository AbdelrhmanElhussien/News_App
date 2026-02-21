import 'package:dio/dio.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:newsapp/api/api_EndPoints.dart';
import 'package:newsapp/api/retrofit/model/News/news_response.dart';
import 'package:newsapp/api/retrofit/model/sources/source_response.dart';
import 'package:retrofit/retrofit.dart';

part 'retrofit_services.g.dart';

/* https://newsapi.org/v2/top-headlines/sources?apiKey=086d58a2697147de9d5f5c8c37203886*/
@RestApi(baseUrl:' https://newsapi.org' )
abstract class RetroFitServices {
  factory RetroFitServices(Dio dio, {String? baseUrl}) = _RetroFitServices;

  @GET(ApiEndpoints.sourceEndPoint)
  Future<Source_response> getSources(
      @Query('apikey') String apiKey,
      @Query('category') String categoryId
      );
  @GET(ApiEndpoints.everyThing)
  Future<News_response>getNewsBySourceId(
      @Query('apikey') String apiKey,
      @Query('sources') String sourceId
      );
}

