import 'package:dio/dio.dart';
import '../config/api_config.dart';

class AuthService {

  final Dio dio = Dio();

  Future<Response> login(
    String email,
    String password,
  ) async {

    return await dio.post(
      "${ApiConfig.baseUrl}/login",
      data: {
        "email": email,
        "password": password,
      },
    );
  }

  Future<Response> register({
    required String name,
    required String email,
    required String phone,
    required String password,
  }) async {

    return await dio.post(
      "${ApiConfig.baseUrl}/register",
      data: {
        "name": name,
        "email": email,
        "phone": phone,
        "password": password,
      },
    );
  }
}