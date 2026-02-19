import 'package:hw30/core/api_client.dart';

class UserRepository {
  final ApiClient apiClient;

  UserRepository(this.apiClient);

  Future<String> getData() {
    return apiClient.fetchData();
  }
}
