import 'package:dio/dio.dart';
 class ApiService {
  final String baseUrl = "https://dummyjson.com";
  late Dio dio;

  ApiService() {
    dio = Dio(
      BaseOptions(
        baseUrl: baseUrl,
        connectTimeout: const Duration(seconds: 10),
        receiveTimeout: const Duration(seconds: 10),
        headers: {
          "Content-Type": "application/json",
        },
      ),
    );
  }

  Future<Response> getUsers() async {
    return await dio.get("/users");
  }
  Future<Response> login({
    required String username,
    required String password,
  }) async {
    try {
      final res = await dio.post(
        "/auth/login",
        data: {
          "username": username,
          "password": password,
        },
      );
      return res;
    } on DioException catch (e) {
      String errorMsg = e.response?.data["message"] ?? "Login failed";
      throw Exception(errorMsg);
    }
  }
  Future<Response> signUp({
    required String username,
    required String email,
    required String password,
  }) async {
    try {
      final res = await dio.post(
        "/users/add",
        data: {
          "username": username,
          "email": email,
          "password": password,
          "firstName": username,
          "lastName": "User",
        },
      );
      return res;
    } on DioException catch (e) {
      String errorMsg = e.response?.data["message"] ?? "Sign up failed";
      throw Exception(errorMsg);
    }
  }
}