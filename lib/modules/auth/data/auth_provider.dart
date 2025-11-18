import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:medcub/data/network_calls/base_response.dart';
import 'package:medcub/modules/auth/data/auth_notifier.dart';
import '../data/auth_repository.dart';

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  final dio = ref.read(dioClientProvider);
  return AuthRepository(dio);
});

final authNotifierProvider =
    StateNotifierProvider<AuthNotifier, bool>((ref) {
  final repo = ref.read(authRepositoryProvider);
  return AuthNotifier(repo);
});
