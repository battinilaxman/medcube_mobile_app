import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:medcub/data/network_calls/base_response.dart';
import 'package:medcub/modules/forgetpassword/data/forget_password_notifier.dart';
import 'forget_password_repository.dart';

final forgetPasswordProvider =
    StateNotifierProvider<ForgetPasswordNotifier, AsyncValue<Map<String, dynamic>>>(
  (ref) => ForgetPasswordNotifier(ForgetPasswordRepository(
      ref.read(dioClientProvider)
  )),
);

