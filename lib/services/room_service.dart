import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../config/api_config.dart';

class RoomService {
  final Dio dio = Dio();

  // =========================
  // CUSTOMER: Available Rooms
  // =========================
  Future<Response> getAvailableRooms() async {
    SharedPreferences prefs =
        await SharedPreferences.getInstance();

    String token = prefs.getString('token') ?? '';

    return await dio.get(
      "${ApiConfig.baseUrl}/available-rooms",
      options: Options(
        headers: {
          "Authorization": "Bearer $token",
          "Accept": "application/json",
        },
      ),
    );
  }

  // =========================
  // ADMIN: All Rooms
  // =========================
  Future<Response> getAllRooms() async {
    SharedPreferences prefs =
        await SharedPreferences.getInstance();

    String token = prefs.getString('token') ?? '';

    return await dio.get(
      "${ApiConfig.baseUrl}/rooms",
      options: Options(
        headers: {
          "Authorization": "Bearer $token",
          "Accept": "application/json",
        },
      ),
    );
  }
}