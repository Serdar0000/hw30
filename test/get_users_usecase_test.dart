import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:hw30/core/api_client.dart';
import 'package:hw30/data/repositories/user_repository.dart';
import 'package:hw30/domain/get_users_usecase.dart';

final GetIt getIt = GetIt.instance;

class FakeApiClient extends ApiClient {
  @override
  Future<String> fetchData() async => 'Fake data from test';
}

void main() {
  setUp(() async {
    await getIt.reset();

    getIt.registerLazySingleton<ApiClient>(() => FakeApiClient());
    getIt.registerLazySingleton<UserRepository>(
      () => UserRepository(getIt<ApiClient>()),
    );
    getIt.registerLazySingleton<GetUsersUseCase>(
      () => GetUsersUseCase(getIt<UserRepository>()),
    );
  });

  tearDown(() async {
    await getIt.reset();
  });

  test('GetUsersUseCase returns fake data when dependency is overridden', () async {
    final useCase = getIt<GetUsersUseCase>();

    final result = await useCase.execute();

    expect(result, 'Fake data from test');
  });
}
