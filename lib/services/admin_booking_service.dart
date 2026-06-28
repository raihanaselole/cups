import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../config/api_config.dart';

class AdminBookingService {
  final Dio dio = Dio();

  Future<Response> getAllBookings() async {
    SharedPreferences prefs =
        await SharedPreferences.getInstance();

    String token = prefs.getString('token') ?? '';

    return await dio.get(
      "${ApiConfig.baseUrl}/admin/bookings",
      options: Options(
        headers: {
          "Authorization": "Bearer $token",
          "Accept": "application/json",
        },
      ),
    );
  }
}