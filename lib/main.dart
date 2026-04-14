import 'package:flutter/material.dart';
import 'inicio.dart';
import 'capturaproductos.dart';
import 'verproductos.dart';

void main() {
  runApp(const MoonSweetApp());
}

class MoonSweetApp extends StatelessWidget {
  const MoonSweetApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Moon Sweet Boutique',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        // Colores base: Lilas y rosas
        primaryColor: const Color(0xFFC8A2C8), // Lila clásico
        scaffoldBackgroundColor: const Color(0xFFFAF5FA), // Fondo claro
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFFC8A2C8),
          foregroundColor: Colors.black, // Texto negro en la app bar
          elevation: 0,
        ),
        textTheme: const TextTheme(
          bodyMedium: TextStyle(color: Colors.black87),
          bodyLarge: TextStyle(color: Colors.black),
          titleLarge: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFFFFD1DC), // Rosa pastel
            foregroundColor: Colors.black, // Texto negro en los botones
            textStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            elevation: 5,
            padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
          ),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: const BorderSide(color: Color(0xFFC8A2C8)),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: const BorderSide(color: Color(0xFFC8A2C8)),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: const BorderSide(color: Color(0xFFC8A2C8), width: 2),
          ),
          labelStyle: const TextStyle(color: Colors.black87),
          prefixIconColor: const Color(0xFFC8A2C8),
        ),
      ),
      initialRoute: '/inicio',
      routes: {
        '/inicio': (context) => const InicioScreen(),
        '/captura': (context) => const CapturaProductosScreen(),
        '/ver': (context) => const VerProductosScreen(),
      },
    );
  }
}
