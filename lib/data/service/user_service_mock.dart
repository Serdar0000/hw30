import 'user_service.dart';

class UserServiceMock implements UserService {
  @override
  Future<String> getUserData() async {
    // Simulate fetching mock data
    await Future.delayed(Duration(seconds: 4));
    return "Mock user data";
  }
}