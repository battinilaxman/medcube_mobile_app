import 'package:flutter_riverpod/legacy.dart';
import 'package:medcub/core/storageservice/storage_service.dart';
import '../data/auth_repository.dart';

class AuthNotifier extends StateNotifier<bool> {
  final AuthRepository repository;

  AuthNotifier(this.repository) : super(false);

 Future<bool> login(String email, String password) async {
  try {
    state = true;

    final result = await repository.login(email, password);

    if (result["token"] != null) {
      print("✅ Login Successful: ${result['message']}");
      await StorageService.saveToken(result["token"]);
      return true; // <-- LOGIN SUCCESS
    } else {
      print("❌Login Failed: ${result['message']}");
      return false;
    }
  } catch (e) {
    print("❌ Login Error: $e");
    return false;
  } finally {
    state = false;
  }
}

}