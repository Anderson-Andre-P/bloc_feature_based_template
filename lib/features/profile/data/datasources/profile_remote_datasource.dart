import '../../../../core/network/api_endpoints.dart';
import '../../../../core/network/http_client.dart';
import '../models/profile_model.dart';

abstract class ProfileRemoteDataSource {
  Future<ProfileModel> getProfile(int id);
}

class ProfileRemoteDataSourceImpl implements ProfileRemoteDataSource {
  final HttpClient _httpClient;
  const ProfileRemoteDataSourceImpl(this._httpClient);

  @override
  Future<ProfileModel> getProfile(int id) async {
    final response = await _httpClient.get('${ApiEndpoints.users}/$id');
    return ProfileModel.fromJson(response['data'] as Map<String, dynamic>);
  }
}
