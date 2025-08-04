import 'dart:io';

import 'package:dio/dio.dart';
import 'package:ecommerce_app/core/constants/api_constants.dart';
import 'package:ecommerce_app/core/errors/custom_exception.dart';

class ApiService {
  ApiService._internal()
      : _dio = Dio(
          BaseOptions(
            baseUrl: ApiConstants.baseUrl,
            headers: {'Content-Type': 'application/json'},
          ),
        ) {
    _dio.interceptors.add(InterceptorsWrapper(
      onRequest: (options, handler) {
        print('➡️ REQUEST:');
        print('URL: ${options.baseUrl}${options.path}');
        print('Method: ${options.method}');
        print('Headers: ${options.headers}');
        if (options.data != null) print('Body: ${options.data}');
        if (options.queryParameters.isNotEmpty) {
          print('Query: ${options.queryParameters}');
        }
        return handler.next(options);
      },
      onResponse: (response, handler) {
        print(' RESPONSE:');
        print('Status Code: ${response.statusCode}');
        print('Data: ${response.data}');
        return handler.next(response);
      },
      onError: (DioError e, handler) {
        print(' ERROR:');
        print('Message: ${e.message}');
        print('Type: ${e.type}');
        print('Response: ${e.response?.data}');
        return handler.next(e);
      },
    ));
  }

  static final ApiService _instance = ApiService._internal();

  factory ApiService() => _instance;

  final Dio _dio;

  Future<Response> get(String path, {Map<String, dynamic>? queryParams}) async {
    try {
      return await _dio.get(path, queryParameters: queryParams);
    } catch (e) {
      _handleError(e);
    }
    throw CustomeExecption("Unknown error occurred.");
  }

  // Future<Response> post(String path, {Map<String, dynamic>? data}) async {
  //   try {
  //     return await _dio.post(path, data: data);
  //   } catch (e) {
  //     _handleError(e);
  //   }
  //   throw CustomeExecption("Unknown error occurred.");
  // }
  Future<Response> post(
  String path, {
  dynamic data, // allow both Map and FormData
 
}) async {
  try {
    
    return await _dio.post(path, data: data);
  } catch (e) {
    _handleError(e);
    throw CustomeExecption("Unknown error occurred.");
  }
}

  Future<Response> put(String path, {Map<String, dynamic>? data}) async {
    try {
      return await _dio.put(path, data: data);
    } catch (e) {
      _handleError(e);
    }
    throw CustomeExecption("Unknown error occurred.");
  }

  Future<Response> delete(String path) async {
    try {
      return await _dio.delete(path);
    } catch (e) {
      _handleError(e);
    }
    throw CustomeExecption("Unknown error occurred.");
  }

  void _handleError(Object e) {
    if (e.toString().contains("SocketException")) {
      throw CustomeExecption("No internet connection.");
    } else if (e.toString().contains("500")) {
      throw CustomeExecption("Server error. Please try again later.");
    } else {
      throw CustomeExecption("Unexpected error. Try again.");
    }
  }
  
   Future<String> uploadImage(File imageFile) async {
    final String uploadUrl = 'https://api.escuelajs.co/api/v1/files/upload';

    final formData = FormData.fromMap({
      'file': await MultipartFile.fromFile(imageFile.path),
    });

    try {
      final response = await _dio.post(uploadUrl, data: formData);

      if (response.statusCode == 201) {
        return response.data['location']; 
      } else {
        throw Exception('Upload failed');
      }
    } catch (e) {
     if (e.toString().contains("SocketException")) {
      throw CustomeExecption("No internet connection.");
    } else if (e.toString().contains("500")) {
      throw CustomeExecption("Server error. Please try again later.");
    } else {
      throw CustomeExecption("Unexpected error. Try again.");
    }
    }
  }
}
