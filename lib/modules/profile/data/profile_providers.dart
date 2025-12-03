import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:medcub/data/network_calls/base_network.dart';
import 'package:medcub/data/network_calls/base_response.dart';
import 'package:medcub/models/profile_model.dart';
import 'package:medcub/modules/profile/data/profile_notifier.dart';
import 'package:medcub/modules/profile/data/profile_repository.dart';

final profileRepositoryProvider = Provider<ProfileRepository>((ref) {
  return ProfileRepository(ref.read(dioClientProvider));
});

final profileNotifierProvider =
    StateNotifierProvider<ProfileNotifier, AsyncValue<Profile>>((ref) {
  return ProfileNotifier(ref.read(profileRepositoryProvider));
});
