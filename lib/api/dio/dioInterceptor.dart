import 'package:dio/dio.dart';
import 'package:newsapp/api/api_const.dart';

// class DioInterceptor1 extends InterceptorsWrapper {
//
//   @override
//   void onResponse(Response<dynamic> response, ResponseInterceptorHandler handler) {
//     // TODO: implement onResponse
//     super.onResponse(response, handler);
//   }
//
//   @override
//   void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
//     // TODO: implement onRequest
//     super.onRequest(options, handler);
//   }
//
//   @override
//   void onError(DioException err, ErrorInterceptorHandler handler) {
//     // TODO: implement onError
//     super.onError(err, handler);
//   }
// }
class DioInterceptor implements Interceptor{
@override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
  print('onRequest:${options.baseUrl}');
    // TODO: implement onRequest
  options.headers.addAll({'x-Api-key':ApiConst.apiKey});
     handler.next(options);
  }
  @override
  void onResponse(Response<dynamic> response, ResponseInterceptorHandler handler) {
    // TODO: implement onResponse
print('Stauts Code : ${response.statusCode}');
    handler.next(response);

  }
  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    // TODO: implement onError
    handler.next(err);

  }
}