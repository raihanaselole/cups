import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../config/api_config.dart';

class PaymentService {

  final Dio dio = Dio();

  Future<Map<String, dynamic>> createPayment(
      int bookingId) async {

    SharedPreferences prefs =
        await SharedPreferences.getInstance();

    String token =
        prefs.getString('token') ?? '';

    final response = await dio.post(
      "${ApiConfig.baseUrl}/payments/$bookingId",
      options: Options(
        headers: {
          "Authorization": "Bearer $token",
          "Accept": "application/json",
        },
      ),
    );

    return response.data;
  }
}