import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:medcub/data/network_calls/base_response.dart';
import 'package:medcub/models/transport_details_model.dart';
import 'package:medcub/modules/transport_details/data/transport_details_repository.dart';
import 'package:medcub/data/network_calls/base_network.dart'; // for dioClientProvider

final transportDetailsRepoProvider = Provider<TransportDetailsRepository>((ref) {
  return TransportDetailsRepository(ref.read(dioClientProvider));
});

final transportDetailsProvider =
    StateNotifierProvider<TransportDetailsNotifier, AsyncValue<TransportDetailsModel>>(
  (ref) => TransportDetailsNotifier(ref.read(transportDetailsRepoProvider)),
);

class TransportDetailsNotifier extends StateNotifier<AsyncValue<TransportDetailsModel>> {
  final TransportDetailsRepository repository;

  TransportDetailsNotifier(this.repository) : super(const AsyncLoading());

  Future<void> load(String id) async {
    try {
      state = const AsyncLoading();
      final data = await repository.getTransportDetails(id);
      state = AsyncData(data);
    } catch (e, s) {
      print("❌ ERROR LOADING DETAILS: $e");
      state = AsyncError(e, s);
    }
  }
}
