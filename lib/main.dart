import 'package:flutter/material.dart';
import 'screens/splash_screen.dart';
import 'screens/login_screen.dart';
import 'screens/dashboard_screen.dart';
import 'screens/analisis_screen.dart';
import 'screens/profil_screen.dart';

void main() {
  runApp(SentimenDesaApp());
}

class SentimenDesaApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false,
      title: 'Analisis Sentimen Desa',
      theme: ThemeData(
        primarySwatch: Colors.green,
        fontFamily: 'Poppins',
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => SplashScreen(),
        '/login': (context) => LoginScreen(),
        '/dashboard': (context) => DashboardScreen(),
        '/analisis': (context) => AnalisisScreen(),
        '/profil': (context) => ProfilScreen(),
      },
    );
  }
}
