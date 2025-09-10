import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'screens/auth/login_screen.dart';
import 'screens/auth/register_screen.dart';
import 'screens/home/home_screen.dart';

// Supabase credentials
const String supabaseUrl = 'https://xwtjebjxghzfbcfclwbd.supabase.co';
const String supabaseKey =
    'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Inh3dGplYmp4Z2h6ZmJjZmNsd2JkIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NTc0MzUzMDIsImV4cCI6MjA3MzAxMTMwMn0.PZ9mllqoDyIG0Oer-nNXvcNhxrSzlNEOL370EZ5Ejj4';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Supabase.initialize(
    url: supabaseUrl,
    anonKey: supabaseKey,
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Healthy Waves',
      theme: ThemeData(
        primarySwatch: Colors.teal,
        scaffoldBackgroundColor: const Color(0xFFF6FAF9),
      ),
      initialRoute: '/login',
      routes: {
        '/login': (context) => const LoginScreen(),
        '/register': (context) => const RegisterScreen(),
        ''
        '/home': (context) => const HomeScreen(),
      },
    );
  }
}
