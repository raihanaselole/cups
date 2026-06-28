import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../config/api_config.dart';

class BookingService {
  final Dio dio = Dio();

  Future<Response> createBooking({
    required int roomId,
    required String checkIn,
    required String checkOut,
  }) async {

    SharedPreferences prefs =
        await SharedPreferences.getInstance();

    String token =
        prefs.getString('token') ?? '';

    return await dio.post(
      "${ApiConfig.baseUrl}/bookings",
      data: {
        "room_id": roomId,
        "check_in": checkIn,
        "check_out": checkOut,
      },
      options: Options(
        headers: {
          "Authorization": "Bearer $token",
          "Accept": "application/json",
        },
      ),
    );
  }

  Future<Response> getMyBookings() async {

    SharedPreferences prefs =
        await SharedPreferences.getInstance();

    String token =
        prefs.getString('token') ?? '';

    return await dio.get(
      "${ApiConfig.baseUrl}/my-bookings",
      options: Options(
        headers: {
          "Authorization": "Bearer $token",
          "Accept": "application/json",
        },
      ),
    );
  }
}