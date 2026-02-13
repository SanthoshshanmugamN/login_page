import 'dart:io';

import 'package:dio/dio.dart';

class ApiService {
  final String baseUrl = "https://dummyjson.com";
  late Dio dio;
  ApiService(){
    dio = Dio(
      BaseOptions(
        baseUrl: baseUrl,
        connectTimeout: const Duration(seconds: 10),
        receiveTimeout: const Duration(seconds: 10),
        headers: {
          "Content-type" : "application/json",
        },
      )
    );
  }

  Future<Response> getUsers() async{
    return await dio.get("/users");
  }

  Future<Response> login({
    required String email,
    required String password,
}) async{
    try{
      final res = await dio.post(
        "/login",
        data: {
          "email" : email,
          "password" : password,
        },
      );
      return res;
    } on DioException catch(e){
      throw Exception(
        e.response?.data["error"] ?? "Login failed"
      );
    }
  }
}