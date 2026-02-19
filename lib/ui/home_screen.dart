import 'package:flutter/material.dart';
import 'package:hw30/di/service_locator.dart';
import 'package:hw30/domain/get_users_usecase.dart';

class HomeScreen extends StatelessWidget {
  final GetUsersUseCase useCase = getIt<GetUsersUseCase>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:Center(
      child: 
      FutureBuilder(
        future: useCase.execute(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) return CircularProgressIndicator();
          return Text(snapshot.data!);
        },
      ),
      ),
    );
  }
}
