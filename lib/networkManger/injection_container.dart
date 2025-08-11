import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:restapi_clean_architechture/utils/print_value.dart';

Dio getDio() {
  Dio dio = Dio();
  dio.interceptors.add(
    InterceptorsWrapper(
      onRequest: (RequestOptions options, handler) {
        printValue(tag: 'API URL : ', '${options.uri}');
        printValue(tag: 'Header  : ', '${options.headers}');
        printValue(tag: 'Request Body  : ', jsonEncode(options.data));
        return handler.next(options);
      },

      onResponse: (Response response, ResponseInterceptorHandler handler) {
        printValue(tag: 'API Response ', response.data);
        return handler.next(response);
      },

      onError: (DioException e, handler) {
        printValue(tag: 'STATUS CODE :', '${e.response?.statusCode ?? ""}');
        printValue(tag: 'ERROR DATA  :', '${e.response?.data ?? ""}');
        return handler.next(e);
      },
    ),
  );
  return dio;
}
