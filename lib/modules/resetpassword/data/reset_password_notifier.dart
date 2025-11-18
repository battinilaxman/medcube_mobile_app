import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'reset_password_state.dart';
import 'reset_password_repository.dart';

class ResetPasswordNotifier extends StateNotifier<ResetPasswordState> {
  final ResetPasswordRepository repository;

  ResetPasswordNotifier(this.repository) : super(const ResetPasswordState());

  Future<void> resetUserPassword({
    required String email,
    required String otp,
    required String newPassword,
  }) async {
    try {
      state = state.copyWith(loading: true, message: "");
      print("🔄 Notifier → Resetting password...");

      final res = await repository.resetPassword(
        email: email,
        otp: otp,
        newPassword: newPassword,
      );

      print("📥 Notifier Response → $res");

      state = state.copyWith(
        loading: false,
        success: res["success"] == true,
        message: res["message"] ?? "",
      );
    } catch (e) {
      print("❌ Reset notifier error: $e");
      state = state.copyWith(
        loading: false,
        success: false,
        message: "Something went wrong: $e",
      );
    }
  }
}
