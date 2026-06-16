import '../../../../../core/error/exceptions.dart';
import '../../models/user_model.dart';
import '../auth_remote_datasource.dart';

// Simulates auth API for demo purposes.
// Replace AuthRemoteDataSource registration in service_locator.dart with
// AuthRemoteDataSourceImpl to switch to a real API.
class FakeAuthRemoteDataSource implements AuthRemoteDataSource {
  static const _validEmail = 'user@example.com';
  static const _validPassword = 'password123';
  static const _fakeToken = 'fake-jwt-token-for-demo';

  static const _fakeUser = UserModel(
    id: 1,
    email: _validEmail,
    firstName: 'John',
    lastName: 'Doe',
    avatar: 'https://i.pravatar.cc/150?img=1',
  );

  @override
  Future<String> login(String email, String password) async {
    await Future.delayed(const Duration(milliseconds: 800));
    if (email == _validEmail && password == _validPassword) return _fakeToken;
    throw const UnauthorizedException();
  }

  @override
  Future<UserModel> getUser(int id) async {
    await Future.delayed(const Duration(milliseconds: 400));
    return _fakeUser;
  }
}
