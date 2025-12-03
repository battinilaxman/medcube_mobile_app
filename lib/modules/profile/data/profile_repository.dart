import 'package:medcub/core/const_urls.dart';
import 'package:medcub/data/network_calls/base_network.dart';
import 'package:medcub/models/profile_model.dart';

class ProfileRepository {
  final DioClient dioClient;

  ProfileRepository(this.dioClient);

  Future<Profile> getProfile() async {
    final response = await dioClient.dio.get(URLS.profile);

    print("🌍 RAW PROFILE API RESPONSE:");
    print(response.data);

    // FIX: Parse Map directly — DO NOT use profileFromJson()
    return Profile.fromJson(response.data);
  }
}
