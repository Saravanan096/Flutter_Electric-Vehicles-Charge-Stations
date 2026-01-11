import 'package:flutter/material.dart';
import 'login_page.dart';

void main() async {
  runApp(const EVChargeStationApp());
}

class EVChargeStationApp extends StatelessWidget {
  const EVChargeStationApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'EV Charge Station',
      theme: ThemeData(
        primarySwatch: Colors.green, // Professional green theme for EV
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: const LoginPage(),
    );
  }
}
