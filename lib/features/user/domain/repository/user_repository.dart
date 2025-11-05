import 'package:dartz/dartz.dart';
import 'package:flutter_template/features/user/data/model/user_model.dart';

abstract class UserRepository {
  Future<Either<void, List<UserModel>>> getUserById(String id);
}