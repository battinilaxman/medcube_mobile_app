import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:get/get_connect.dart';
import 'package:medcub/models/transport_model.dart';

import 'package:medcub/modules/home/data/transportRepository.dart';


class TransportNotifier extends StateNotifier<AsyncValue<List<Transportmodel>>> {
  final TransportRepository repository;
  final String status;

  TransportNotifier(this.repository, this.status)
      : super(const AsyncLoading()) {
    loadTransports();
  }

  Future<void> loadTransports() async {
    try {
      state = const AsyncLoading();
      final data = await repository.fetchTransports(status);
      print("===================================================");
      print("transport_notifier.dart: Fetched transports");
      print("Fetched ${data.length} transports with status $status");
      print("===================================================");
      state = AsyncData(data);
    } catch (e, st) {
      state = AsyncError(e, st);
    }
  }
}
