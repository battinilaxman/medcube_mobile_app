import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:medcub/data/network_calls/base_network.dart';
import 'package:medcub/modules/resetpassword/data/reset_password_state.dart';
import 'reset_password_notifier.dart';
import 'reset_password_repository.dart';

final resetPasswordRepositoryProvider = Provider<ResetPasswordRepository>((ref) {
  return ResetPasswordRepository(DioClient());
});

final resetPasswordNotifierProvider =
    StateNotifierProvider<ResetPasswordNotifier, ResetPasswordState>((ref) {
  final repo = ref.watch(resetPasswordRepositoryProvider);
  return ResetPasswordNotifier(repo);
});
