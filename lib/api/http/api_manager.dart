import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:newsapp/api/api_EndPoints.dart';
import 'package:newsapp/api/api_const.dart';
import 'package:newsapp/model/news_respons.dart';
import 'package:newsapp/model/sources_response.dart';

class ApiManager {
  /* https://newsapi.org/v2/top-headlines/sources?apiKey=086d58a2697147de9d5f5c8c37203886*/
  static Future<SourcesResponse> getsources( String categoryId) async {
    Uri url = Uri.https(ApiConst.baseUrl, ApiEndpoints.sourceEndPoint, {
      'apiKey': ApiConst.apiKey,
      'category':categoryId
    });
    try {
      var respons = await http.get(url);
      var responsBody = respons.body;

      ///String => json
      var json = jsonDecode(responsBody);

      ///json=>obj
      return SourcesResponse.fromJson(json);
    } catch (e) {
      rethrow;
    }
  }


  /*
https://newsapi.org/v2/everything?apiKey=086d58a2697147de9d5f5c8c37203886  * */
  static Future<NewsRespons> getNewsBySourceId(String sourceid) async {
    Uri url = Uri.https(ApiConst.baseUrl, ApiEndpoints.everyThing, {
      'apiKey': ApiConst.apiKey,
      'sources': sourceid,
    });
    try {
      var respons = await http.get(url);
      var responseBody = respons.body;
      var json = jsonDecode(responseBody);
      return NewsRespons.fromJson(json);
    } catch (e) {
      rethrow;
    }
  }

  static Future<NewsRespons> searchNews({
    required String query,
    String? searchIn,
  }) async {
    try {
      final encodedQuery = Uri.encodeComponent(query);

      Uri url = Uri.https(
        ApiConst.baseUrl,
        ApiEndpoints.everyThing,
        {
          'apiKey': '8dxGS8x26971z7He0xtEEcJbc37203896',
          'q': encodedQuery,
          if (searchIn != null && searchIn.isNotEmpty) 'searchIn': searchIn,
        },
      );

      http.Response response = await http.get(url);
      var respons = await http.get(url);
      var responsBody = respons.body;
      var json = jsonDecode(responsBody);
      NewsRespons newsResponse = NewsRespons.fromJson(json);
      return newsResponse;
    } catch (e) {
      throw Exception('Failed to search news: $e');
    }
  }
}
