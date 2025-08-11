import 'package:dio/dio.dart';
import 'package:restapi_clean_architechture/networkManger/injection_container.dart';

class DioHelper {
  Dio dio = getDio();
  Options options = Options(
    receiveDataWhenStatusError: true,
    contentType: 'application/json',
    sendTimeout: Duration(seconds: 10),
    receiveTimeout: Duration(seconds: 30),
  );

  Map<String, dynamic> headers = {"isAuthRequired": 'Bearer token'};
  // GET REQUEST .....
  Future<dynamic> get({
    required String url,
    bool isAuthRequired = false,
  }) async {
    if (isAuthRequired) {
      options.headers = headers;
    }
    try {
      Response response = await dio.get(url, options: options);
      return response.data;
    } catch (error) {
      return null;
    }
  }

  // POST REQUEST .....

  Future<dynamic> post({
    required String url,
    Object,
    requestBody,
    bool isAuthRequired = false,
  }) async {
    if (isAuthRequired) {
      options.headers = headers;
    }
    try {
      Response response;
      if (requestBody == null) {
        response = await dio.post(url, options: options);
      } else {
        response = await dio.post(url, data: requestBody, options: options);
      }
      return response.data;
    } catch (error) {
      return null;
    }
  }
  // PUT  REQUEST .....

  Future<dynamic> put({
    required String url,
    Object,
    requestBody,
    bool isAuthRequired = false,
  }) async {
    if (isAuthRequired) {
      options.headers = headers;
    }
    try {
      Response response;
      if (requestBody == null) {
        response = await dio.put(url, options: options);
      } else {
        response = await dio.put(url, data: requestBody, options: options);
      }
      return response.data;
    } catch (error) {
      return null;
    }
  }
  // PATCH   REQUEST .....

  Future<dynamic> patch({
    required String url,
    Object,
    requestBody,
    bool isAuthRequired = false,
  }) async {
    if (isAuthRequired) {
      options.headers = headers;
    }
    try {
      Response response;
      if (requestBody == null) {
        response = await dio.patch(url, options: options);
      } else {
        response = await dio.patch(url, data: requestBody, options: options);
      }
      return response.data;
    } catch (error) {
      return null;
    }
  }
  // DELETE   REQUEST .....

  Future<dynamic> delete({
    required String url,
    Object,
    requestBody,
    bool isAuthRequired = false,
  }) async {
    if (isAuthRequired) {
      options.headers = headers;
    }
    try {
      Response response;
      if (requestBody == null) {
        response = await dio.delete(url, options: options);
      } else {
        response = await dio.delete(url, data: requestBody, options: options);
      }
      return response.data;
    } catch (error) {
      return null;
    }
  }
}
