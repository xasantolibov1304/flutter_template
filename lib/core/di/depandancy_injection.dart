import 'package:dio/dio.dart';
import 'package:flutter_template/core/network/interceptor.dart';
import 'package:flutter_template/features/user/data/provider/user_api_client.dart';
import 'package:flutter_template/features/user/data/repository_impl/user_repository_impl.dart';
import 'package:flutter_template/features/user/domain/repository/user_repository.dart';
import 'package:get_it/get_it.dart';

final di = GetIt.instance;

void setupDependencyInjection() {
  // Register your dependencies here
  // Example:
  // di.registerLazySingleton<YourService>(() => YourServiceImpl());

  di.registerLazySingleton(() {
    final dio = Dio();
    dio.interceptors.add(CustomInterceptor());
    return dio;
  });

  di.registerLazySingleton<UserApiClient>(() => UserApiClient(di()));
  di.registerLazySingleton<UserRepository>(() => UserRepositoryImpl(di()));
}
