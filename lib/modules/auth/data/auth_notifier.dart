import 'package:flutter_riverpod/legacy.dart';
import 'package:medcub/core/storageservice/storage_service.dart';
import 'auth_repository.dart';

class AuthNotifier extends StateNotifier<bool> {
  final AuthRepository repository;

  AuthNotifier(this.repository) : super(false);

  Future<bool> login(String username, String password) async {
  try {
    state = true;

    final result = await repository.login(username, password);

    if (result["access_token"] != null) {
      print("✅ LOGIN SUCCESSFUL");
      print("Access Token: ${result["access_token"]}");
      print("Refresh Token: ${result["refresh_token"]}");
      await StorageService.saveToken(result["access_token"]);
      await StorageService.saveRefreshToken(result["refresh_token"]);
      return true;
    }

    return false;
  } catch (e) {
    print("❌LOGIN ERROR: $e");

    if (e.toString().contains("invalid_credentials")) {
      throw "Incorrect email or password";
    }

    if (e.toString().contains("internal_server_error")) {
      throw "Internal Server Error";
    }

    if (e.toString().contains("network_error")) {
      throw "No Internet Connection";
    }

    throw "Something went wrong.";
  } finally {
    state = false;
  }
}
Future<void> logout() async {
    try {
      state = true;
      await repository.logout();          // call API
      await StorageService.clear();       // clear local tokens
      print("✅ LOGOUT SUCCESSFUL");
    } catch (e) {
      print("❌ LOGOUT ERROR: $e");
      if (e.toString().contains("network_error")) {
        throw "No Internet Connection";
      }
      throw "Failed to logout, please try again.";
    } finally {
      state = false;
    }
  }
}
