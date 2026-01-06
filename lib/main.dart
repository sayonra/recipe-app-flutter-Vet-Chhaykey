import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'screens/onboarding_screen.dart';
import 'providers/favorites_provider.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => FavoritesProvider()),
      ],
      child: const ECoffeeApp(),
    ),
  );
}

class ECoffeeApp extends StatelessWidget {
  const ECoffeeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'E-Coffee App',
      debugShowCheckedModeBanner: false,

      theme: ThemeData(
        brightness: Brightness.light,

        // 🔥 Make entire app background pure white
        scaffoldBackgroundColor: Colors.white,

        // 🔥 Make pages (Material widgets) also white
        colorScheme: ColorScheme.light(
          primary: Colors.deepOrange,
          surface: Colors.white,
          background: Colors.white,
        ),

        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.white,
          elevation: 0,
          iconTheme: IconThemeData(color: Colors.black),
          titleTextStyle: TextStyle(
            color: Colors.black,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),

        // 🔥 Input/TextField background white
        inputDecorationTheme: const InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderSide: BorderSide(color: Colors.black12),
          ),
        ),
      ),

      home: const OnboardingScreen(),
    );
  }
}
