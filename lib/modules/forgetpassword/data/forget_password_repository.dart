import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:medcub/core/const_urls.dart';
import 'package:medcub/data/network_calls/base_network.dart';

class ForgetPasswordRepository {
  final DioClient dioClient;

  ForgetPasswordRepository(this.dioClient);

  Future<Map<String, dynamic>> sendOtp(String email) async {
    final response = await dioClient.dio.post(
      URLS.forgetpassword,
      data: {"email": email},
    );

    return response.data;
  }
}
