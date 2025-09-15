import 'package:flutter/material.dart';
import 'package:urbantrack/Admin/home_admin.dart';
void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  

  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: 'App Admin',
      debugShowCheckedModeBanner: false,
      home: HomeAdmin(),
    );
  }
}
