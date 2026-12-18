import 'package:material_ui/material_ui.dart';
import 'package:flutter_app/apps/themes/colors.dart';
import 'package:flutter_app/apps/pages/login_pages.dart';
import 'package:flutter_app/apps/pages/bottom_navbar.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Trip App',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: kPrimary),
        useMaterial3: true,
        fontFamily: 'Roboto',
      ),
      routes: {'/home': (context) => const BottomNavbar()},
      home: const LoginPages(),
    );
  }
}
