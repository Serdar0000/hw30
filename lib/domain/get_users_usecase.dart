import 'package:hw30/data/repositories/user_repository.dart';

class GetUsersUseCase {
  final UserRepository repository;

  GetUsersUseCase(this.repository);

  Future<String> execute() {
    return repository.getData();
  }
}
