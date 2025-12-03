import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:medcub/models/profile_model.dart';
import 'package:medcub/modules/profile/data/profile_repository.dart';

class ProfileNotifier extends StateNotifier<AsyncValue<Profile>> {
  final ProfileRepository repository;

  ProfileNotifier(this.repository) : super(const AsyncLoading());

  Future<void> loadProfile() async {
    try {
      state = const AsyncLoading();

      final profile = await repository.getProfile();

      state = AsyncData(profile);
    } catch (e, stack) {
      state = AsyncError(e, stack);
    }
  }
}
