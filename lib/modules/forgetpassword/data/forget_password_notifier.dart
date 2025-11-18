import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:medcub/modules/forgetpassword/data/forget_password_repository.dart';

class ForgetPasswordNotifier extends StateNotifier<AsyncValue<Map<String, dynamic>>> {
  final ForgetPasswordRepository repository;

  ForgetPasswordNotifier(this.repository) : super(const AsyncValue.data({}));

  Future<void> sendOtp(String email) async {
  state = const AsyncValue.loading();

  print("🚀API CALL STARTED: Sending email = $email");

  try {
    final response = await repository.sendOtp(email);

    print("✅ API RAW RESPONSE: $response");

    state = AsyncValue.data(response);
  } catch (e, st) {
    print("❌ API ERROR: $e");
    state = AsyncValue.error(e, st);
  }
}
}
