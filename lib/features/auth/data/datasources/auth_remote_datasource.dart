import '../../../../core/network/api_endpoints.dart';
import '../../../../core/network/http_client.dart';
import '../../../../core/storage/secure_storage_service.dart';
import '../../../../core/utils/constants.dart';
import '../models/user_model.dart';

abstract class AuthRemoteDataSource {
  Future<String> login(String email, String password);
  Future<UserModel> getUser(int id);
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final HttpClient _httpClient;
  final SecureStorageService _storage;

  const AuthRemoteDataSourceImpl(this._httpClient, this._storage);

  @override
  Future<String> login(String email, String password) async {
    final response = await _httpClient.post(
      ApiEndpoints.login,
      {'email': email, 'password': password},
    );
    final token = response['token'] as String;
    await _storage.write(StorageKeys.token, token);
    return token;
  }

  @override
  Future<UserModel> getUser(int id) async {
    final response = await _httpClient.get('${ApiEndpoints.users}/$id');
    return UserModel.fromJson(response['data'] as Map<String, dynamic>);
  }
}
