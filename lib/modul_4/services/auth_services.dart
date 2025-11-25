import 'package:dio/dio.dart';
import 'package:flutter_venturo/modul_4/models/user_model.dart';
import 'package:hive_flutter/adapters.dart';

class AuthServices {
  final dio = Dio(
    BaseOptions(
      baseUrl: 'https://691ebc3fbb52a1db22bee06b.mockapi.io/api/',
      connectTimeout: Duration(seconds: 3),
      receiveTimeout: Duration(seconds: 3),
    ),
  );

  Future<Response> login(String email, String password) async {
    try {
      final response = await dio.get(
        "users",
        queryParameters: {"email": email, "password": password},
      );

      final data = response.data;

      final user = UserModel.fromJson(data[0]);

      final box = Hive.box<UserModel>("user");
      box.put("currentUser", user);

      if (data.isEmpty) {
        throw Exception("Invalid email or password");
      }

      return response;
    } on DioException catch (e) {
      throw Exception(e.message ?? "Failed to login");
    }
  }

  Future<Response> register(String name, String email, String password) async {
    try {
      final response = await dio.post(
        "users",
        data: {"name": name, "email": email, "password": password},
      );

      if (response.data == null) {
        throw Exception("Failed to register");
      }

      return response;
    } on DioException catch (e) {
      throw Exception(e.message ?? "Failed to register");
    }
  }
}
