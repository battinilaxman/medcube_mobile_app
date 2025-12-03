import 'package:medcub/core/const_urls.dart';
import 'package:medcub/data/network_calls/base_network.dart';
import 'package:medcub/models/transport_details_model.dart';

class TransportDetailsRepository {
  final DioClient dioClient;

  TransportDetailsRepository(this.dioClient);

  Future<TransportDetailsModel> getTransportDetails(String id) async {
    final response = await dioClient.dio.get(URLS.transportDetails(id));

    print("🔵 Transport Details API Response:");
    print(response.data);

    return TransportDetailsModel.fromJson(response.data);
  }
}
