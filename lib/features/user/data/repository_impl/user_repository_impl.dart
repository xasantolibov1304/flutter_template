import 'package:dartz/dartz.dart';
import 'package:flutter_template/features/user/data/model/user_model.dart';
import 'package:flutter_template/features/user/data/provider/user_api_client.dart';
import 'package:flutter_template/features/user/domain/repository/user_repository.dart';

class UserRepositoryImpl implements UserRepository {
  final UserApiClient api;

  UserRepositoryImpl(this.api);

  @override
  Future<Either<void, List<UserModel>>> getUserById(String id) async {
    try {
      final user = await api.getUsers();
      return Right(user);
    } catch (e) {
      return Left(null);
    }
  }
}