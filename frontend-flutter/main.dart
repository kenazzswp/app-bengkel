import 'package:flutter/material.dart';
import 'screens/vehicle_list_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Manajemen Kendaraan',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true, // biar lebih modern UI
      ),
      home:VehicleListPage(),
    );
  }
}
