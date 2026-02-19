import 'user_service.dart';

class UserServiceReal implements UserService {
  @override
  Future<String> getUserData() async {
    // Simulate fetching real data from server
    await Future.delayed(Duration(seconds: 1));
    return "Real user data from API";
  }
}