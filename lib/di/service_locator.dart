import 'package:get_it/get_it.dart';
import 'package:hw30/core/api_client.dart';
import 'package:hw30/data/service/user_service.dart';
import 'package:hw30/data/service/user_service_mock.dart';
import 'package:hw30/data/service/user_service_real.dart';
import 'package:hw30/data/repositories/user_repository.dart';
import 'package:hw30/domain/get_users_usecase.dart';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:firebase_core/firebase_core.dart';

final GetIt getIt = GetIt.instance;



Future<void> setupLocator() async {
  await Firebase.initializeApp();
  final SharedPreferences prefs = await SharedPreferences.getInstance();
  getIt.registerSingleton<SharedPreferences>(prefs);

  getIt.registerLazySingleton<ApiClient>(() => ApiClient());
  getIt.registerLazySingleton<UserRepository>(
    () => UserRepository(getIt<ApiClient>()),
  );
  getIt.registerLazySingleton<GetUsersUseCase>(
    () => GetUsersUseCase(getIt<UserRepository>()),
  );
}


Future<void> setup() async {
  if (kDebugMode) {
    getIt.registerLazySingleton<UserService>(
      () => UserServiceMock(),
    );
  } else {
    getIt.registerLazySingleton<UserService>(
      () => UserServiceReal(),
    );
  }
}
