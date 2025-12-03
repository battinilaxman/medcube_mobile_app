import 'package:medcub/core/const_urls.dart';
import 'package:medcub/data/network_calls/base_network.dart';
import 'package:medcub/models/transport_model.dart';

class TransportRepository {
  final DioClient dioClient;

  TransportRepository(this.dioClient);

  Future<List<Transportmodel>> fetchTransports(String status) async {
    final response = await dioClient.dio.get(
      "${URLS.transports}?status=$status",
    );
    return List<Transportmodel>.from(
      response.data.map((x) => Transportmodel.fromJson(x)),
    );
  }
}

