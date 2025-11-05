import 'package:dio/dio.dart';
import 'package:flutter_template/features/user/data/model/user_model.dart';
import 'package:retrofit/error_logger.dart';
import 'package:retrofit/http.dart';

part 'user_api_client.g.dart';

@RestApi()
abstract class UserApiClient {
  factory UserApiClient(Dio dio, {String? baseUrl}) = _UserApiClient;

  @GET('/users')
  Future<List<UserModel>> getUsers();
}