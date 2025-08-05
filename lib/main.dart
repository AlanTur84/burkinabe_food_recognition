import 'package:flutter/material.dart';
import 'screens/home_screen.dart';
import 'services/food_recognition_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize the food recognition service
  final foodRecognitionService = FoodRecognitionService();
  bool serviceInitialized = false;
  String? errorMessage;
  
  try {
    await foodRecognitionService.initialize();
    serviceInitialized = true;
  } catch (e) {
    errorMessage = 'Error initializing food recognition service: $e';
    debugPrint(errorMessage);
  }
  
  runApp(BurkinabeFoodApp(
    serviceInitialized: serviceInitialized,
    errorMessage: errorMessage,
  ));
}

class BurkinabeFoodApp extends StatelessWidget {
  final bool serviceInitialized;
  final String? errorMessage;

  const BurkinabeFoodApp({
    super.key,
    required this.serviceInitialized,
    this.errorMessage,
  });

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Reconnaissance des Plats Burkinabè',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF2E7D32),
          primary: const Color(0xFF2E7D32),
          secondary: const Color(0xFFFFB74D),
          tertiary: const Color(0xFF81C784),
          surface: Colors.white,
          brightness: Brightness.light,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF2E7D32),
          foregroundColor: Colors.white,
          elevation: 0,
          centerTitle: true,
        ),
        cardTheme: CardThemeData(
          elevation: 4,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          clipBehavior: Clip.antiAlias,
        ),
        textTheme: const TextTheme(
          headlineLarge: TextStyle(
            fontSize: 32.0,
            fontWeight: FontWeight.bold,
            letterSpacing: -0.5,
          ),
          headlineMedium: TextStyle(
            fontSize: 28.0,
            fontWeight: FontWeight.bold,
            letterSpacing: -0.5,
          ),
          titleLarge: TextStyle(
            fontSize: 24.0,
            fontWeight: FontWeight.bold,
            letterSpacing: 0.0,
          ),
          bodyLarge: TextStyle(
            fontSize: 18.0,
            letterSpacing: 0.2,
          ),
          bodyMedium: TextStyle(
            fontSize: 16.0,
            letterSpacing: 0.1,
          ),
        ),
      ),
      home: !serviceInitialized && errorMessage != null
          ? ErrorScreen(errorMessage: errorMessage!)
          : const HomeScreen(),
    );
  }
}

class ErrorScreen extends StatelessWidget {
  final String errorMessage;

  const ErrorScreen({super.key, required this.errorMessage});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Erreur'),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.error_outline,
                color: Colors.red,
                size: 64,
              ),
              const SizedBox(height: 16),
              Text(
                'Une erreur est survenue',
                style: Theme.of(context).textTheme.headlineMedium,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              Text(
                errorMessage,
                style: Theme.of(context).textTheme.bodyLarge,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: () {
                  // Restart the app
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => const HomeScreen()),
                  );
                },
                child: const Text('Réessayer'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
