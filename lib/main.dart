import 'package:flutter/material.dart';
import 'package:hw30/di/service_locator.dart';
//import 'package:hw30/ui/home_screen.dart';
import 'package:hw30/ui/home_screen2.dart';

main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await setupLocator();
  await setup();
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: HomeScreen2(),
    );
  }
}
