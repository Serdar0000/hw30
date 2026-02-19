import 'package:flutter/material.dart';
import 'package:hw30/di/service_locator.dart';
import 'package:hw30/data/service/user_service.dart';



class HomeScreen2 extends StatelessWidget {
  HomeScreen2({super.key});
  final UserService userService = getIt<UserService>();


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: FutureBuilder<String>(
          future: userService.getUserData(),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return CircularProgressIndicator();
            } else if (snapshot.hasError) {
              return Text('Error: ${snapshot.error}');
            } else {
              return Text(snapshot.data!);
            }
          },
        ),
      ),
    );
  }
}