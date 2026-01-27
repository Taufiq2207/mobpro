import 'package:flutter/material.dart';
import 'screens/login_page.dart';
import 'screens/home_page.dart';
import 'screens/form_page.dart';
import 'models/note.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'CatatanKu Pro',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF6750A4),
          brightness: Brightness.light,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF6750A4),
          foregroundColor: Colors.white,
          elevation: 2,
        ),
      ),
      // Named Routes
      initialRoute: '/',
      routes: {
        '/': (context) => const LoginPage(),
        '/home': (context) => const HomePage(),
      },
      // onGenerateRoute untuk dynamic routing dengan arguments
      onGenerateRoute: (settings) {
        // Handle form page dengan arguments
        if (settings.name == '/form') {
          final args = settings.arguments as Map<String, dynamic>?;

          if (args != null) {
            return MaterialPageRoute(
              builder: (context) => FormPage(
                mode: args['mode'] as String,
                note: args['note'] as Note?,
              ),
            );
          }

          // Default jika tidak ada arguments
          return MaterialPageRoute(
            builder: (context) => const FormPage(mode: 'add'),
          );
        }

        // Handle home page dengan arguments
        if (settings.name == '/home') {
          final args = settings.arguments as Map<String, dynamic>?;
          return MaterialPageRoute(
            builder: (context) =>
                HomePage(userEmail: args?['email'] as String?),
          );
        }

        // Default route tidak ditemukan
        return null;
      },
      // Handle unknown routes
      onUnknownRoute: (settings) {
        return MaterialPageRoute(
          builder: (context) => Scaffold(
            appBar: AppBar(title: const Text('Error')),
            body: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.error_outline, size: 80, color: Colors.red),
                  const SizedBox(height: 16),
                  const Text(
                    'Halaman tidak ditemukan',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 24),
                  ElevatedButton(
                    onPressed: () {
                      Navigator.pushReplacementNamed(context, '/');
                    },
                    child: const Text('Kembali ke Login'),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
