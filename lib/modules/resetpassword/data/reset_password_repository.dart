
import 'package:medcub/core/const_urls.dart';
import 'package:medcub/data/network_calls/base_network.dart';

class ResetPasswordRepository {
  final DioClient dioClient;

  ResetPasswordRepository(this.dioClient);

  Future<Map<String, dynamic>> resetPassword({
    required String email,
    required String otp,
    required String newPassword,
  }) async {
    try {
      print("📤 API CALL → resetPassword");
      print("➡️ Email: $email");
      print("➡️ OTP: $otp");
      print("➡️ New Password: $newPassword");

      final response = await dioClient.dio.post(
        URLS.resetPassword,
        data: {
          "email": email,
          "otp": otp,
          "newPassword": newPassword,
        },
      );

      print("📥 API RESPONSE → ${response.data}");

      if (response.data is Map<String, dynamic>) {
        return response.data;
      } else {
        return {
          "success": false,
          "message": "Invalid response format",
        };
      }
    } catch (e) {
      print("❌ Reset Password API Error: $e");
      return {
        "success": false,
        "message": "Something went wrong: $e",
      };
    }
  }
}
