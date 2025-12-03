import 'package:medcub/core/const_urls.dart';
import 'package:medcub/core/storageservice/storage_service.dart';
import 'package:medcub/data/network_calls/base_network.dart';

class AuthRepository {
  final DioClient dioClient;

  AuthRepository(this.dioClient);

  Future<Map<String, dynamic>> login(String username, String password) async {
    final response = await dioClient.dio.post(
      URLS.login,
      data: {
        "username": username,
        "password": password,
      },
    );

    return response.data;
  }

  Future<Map<String, dynamic>> refreshToken() async {
    final refresh = await StorageService.getRefreshToken();

    final response = await dioClient.tokenDio.post(
      URLS.refresh,
      data: {
        "refresh_token": refresh,
      },
    );

    return response.data;
  }
   Future<void> logout() async {
    final refresh = await StorageService.getRefreshToken();

    final response = await dioClient.tokenDio.post(
      URLS.logout,
      data: {
        "refresh_token": refresh,
      },
    );

    // Your API returns 204, so just log it
    print("🚪 LOGOUT STATUS: ${response.statusCode}");
  }

}
