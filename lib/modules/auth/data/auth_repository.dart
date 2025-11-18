import 'package:dio/dio.dart';
import 'package:medcub/core/const_urls.dart';
import 'package:medcub/data/network_calls/base_network.dart';

class AuthRepository {
  final DioClient dioClient;

  AuthRepository(this.dioClient);

  Future<Map<String, dynamic>> login(String email, String password) async {
    final response = await dioClient.dio.post(
      URLS.login,
      data: {"email": email, "password": password},
    );

    return response.data;
  }
}
