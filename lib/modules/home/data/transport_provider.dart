import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:medcub/data/network_calls/base_response.dart';
import 'package:medcub/models/transport_model.dart';
import 'package:medcub/modules/home/data/transportRepository.dart';
import 'package:medcub/modules/home/data/trasport_notifier.dart';
  

final transportRepositoryProvider = Provider<TransportRepository>((ref) {
  final dio = ref.read(dioClientProvider);
  return TransportRepository(dio);
});

final activeTransportProvider =
    StateNotifierProvider<TransportNotifier, AsyncValue<List<Transportmodel>>>(
  (ref) {
    final repo = ref.read(transportRepositoryProvider);
    return TransportNotifier(repo, "active");
  },
);
final pendingTransportProvider =
    StateNotifierProvider<TransportNotifier, AsyncValue<List<Transportmodel>>>(
  (ref) {
    final repo = ref.read(transportRepositoryProvider);
    return TransportNotifier(repo, "pending");
  },
);
final historyTransportProvider =
    StateNotifierProvider<TransportNotifier, AsyncValue<List<Transportmodel>>>(
  (ref) {
    final repo = ref.read(transportRepositoryProvider);
    return TransportNotifier(repo, "history");
  },

  
);

