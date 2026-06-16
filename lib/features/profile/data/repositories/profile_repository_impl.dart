import 'package:dartz/dartz.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../../auth/domain/entities/user_entity.dart';
import '../../domain/repositories/profile_repository.dart';
import '../datasources/profile_remote_datasource.dart';

class ProfileRepositoryImpl implements ProfileRepository {
  final ProfileRemoteDataSource _dataSource;
  const ProfileRepositoryImpl(this._dataSource);

  @override
  Future<Either<Failure, UserEntity>> getProfile(int id) async {
    try {
      final profile = await _dataSource.getProfile(id);
      return Right(profile);
    } on UnauthorizedException {
      return const Left(AuthFailure());
    } on NetworkException {
      return const Left(NetworkFailure());
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    }
  }
}
