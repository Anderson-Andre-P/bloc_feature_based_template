import '../../../../../core/error/exceptions.dart';
import '../../models/profile_model.dart';
import '../profile_remote_datasource.dart';

// Simulates profile API for demo purposes.
// Replace ProfileRemoteDataSource registration in service_locator.dart with
// ProfileRemoteDataSourceImpl to switch to a real API.
class FakeProfileRemoteDataSource implements ProfileRemoteDataSource {
  static final _fakeProfiles = <int, ProfileModel>{
    1: const ProfileModel(
      id: 1,
      email: 'user@example.com',
      firstName: 'John',
      lastName: 'Doe',
      avatar: 'https://i.pravatar.cc/150?img=1',
    ),
    2: const ProfileModel(
      id: 2,
      email: 'jane@example.com',
      firstName: 'Jane',
      lastName: 'Smith',
      avatar: 'https://i.pravatar.cc/150?img=2',
    ),
  };

  @override
  Future<ProfileModel> getProfile(int id) async {
    await Future.delayed(const Duration(milliseconds: 600));
    final profile = _fakeProfiles[id];
    if (profile == null) throw const ServerException('User not found');
    return profile;
  }
}
