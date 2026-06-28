import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../config/api_config.dart';

class AdminRoomService {
  final Dio dio = Dio();

  Future<Response> updateStatus(int roomId, String status) async {

    SharedPreferences prefs =
        await SharedPreferences.getInstance();

    String token = prefs.getString('token') ?? '';

    return await dio.post(
      "${ApiConfig.baseUrl}/rooms/$roomId/status",
      data: {
        "status": status,
      },
      options: Options(
        headers: {
          "Authorization": "Bearer $token",
          "Accept": "application/json",
        },
      ),
    );
  }
}