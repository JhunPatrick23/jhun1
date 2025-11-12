import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'login.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  try {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
    runApp(const MyApp());
  } catch (e) {
    // If Firebase fails to initialize, print the error to console
    debugPrint('🔥 Firebase initialization error: $e');
    runApp(const FirebaseInitErrorApp());
  }
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Login UI',
      theme: ThemeData(
        fontFamily: 'Poppins',
        scaffoldBackgroundColor: const Color(0xFFD2E3DD),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF3B6B4B),
          background: const Color(0xFFD2E3DD),
        ),
        textTheme: const TextTheme(
          displayLarge:
              TextStyle(fontFamily: 'Poppins', fontWeight: FontWeight.w600),
          displayMedium:
              TextStyle(fontFamily: 'Poppins', fontWeight: FontWeight.w500),
          displaySmall:
              TextStyle(fontFamily: 'Poppins', fontWeight: FontWeight.w400),
          headlineMedium:
              TextStyle(fontFamily: 'Poppins', fontWeight: FontWeight.w600),
          headlineSmall:
              TextStyle(fontFamily: 'Poppins', fontWeight: FontWeight.w500),
          titleLarge:
              TextStyle(fontFamily: 'Poppins', fontWeight: FontWeight.w600),
          bodyLarge:
              TextStyle(fontFamily: 'Poppins', fontWeight: FontWeight.w400),
          bodyMedium:
              TextStyle(fontFamily: 'Poppins', fontWeight: FontWeight.w400),
          labelLarge:
              TextStyle(fontFamily: 'Poppins', fontWeight: FontWeight.w500),
        ),
      ),
      home: const LoginScreen(),
    );
  }
}

/// Shown only if Firebase fails to initialize
class FirebaseInitErrorApp extends StatelessWidget {
  const FirebaseInitErrorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Colors.redAccent,
        body: Center(
          child: Text(
            '❌ Failed to initialize Firebase.\nPlease check your firebase_options.dart or internet connection.',
            style: TextStyle(
                color: Colors.white, fontSize: 16, fontFamily: 'Poppins'),
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }
}
