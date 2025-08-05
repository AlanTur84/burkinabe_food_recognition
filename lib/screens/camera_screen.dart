import 'dart:io';
import 'package:flutter/material.dart';
import '../models/dish.dart';
import '../widgets/custom_button.dart';
import '../services/food_recognition_service.dart';
import 'results_screen.dart';

class CameraScreen extends StatefulWidget {
  final String imagePath;

  const CameraScreen({
    super.key,
    required this.imagePath,
  });

  @override
  State<CameraScreen> createState() => _CameraScreenState();
}

class _CameraScreenState extends State<CameraScreen> {
  bool _isAnalyzing = false;

  Future<void> _analyzeImage(BuildContext context) async {
    if (_isAnalyzing) return;

    setState(() {
      _isAnalyzing = true;
    });

    try {
      final foodRecognitionService = FoodRecognitionService();
      
      // Check if service is initialized, if not, try to initialize it
      if (!foodRecognitionService.isInitialized) {
        try {
          await foodRecognitionService.initialize();
        } catch (initError) {
          throw Exception('Service de reconnaissance non initialisé. Veuillez redémarrer l\'application. Erreur: $initError');
        }
      }
      
      final result = await foodRecognitionService.recognizeFood(widget.imagePath);

      if (!mounted) return;

      final dish = Dish(
        id: DateTime.now().toString(),
        name: result['name'],
        nameFr: result['name'],
        imageUrl: widget.imagePath,
        nutrition: Nutrition(
          calories: result['calories'].toDouble(),
          proteins: result['proteins'].toDouble(),
          fats: result['fats'].toDouble(),
          carbs: result['carbohydrates'].toDouble(),
        ),
        timestamp: DateTime.now(),
      );

      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => ResultsScreen(dish: dish),
        ),
      );
    } catch (e) {
      if (!mounted) return;
      
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Erreur lors de l\'analyse: ${e.toString()}',
            style: const TextStyle(color: Colors.white),
          ),
          backgroundColor: Colors.red,
          duration: const Duration(seconds: 5),
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          _isAnalyzing = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          'Aperçu de l\'Image',
          style: TextStyle(
            color: Colors.white,
            fontSize: 24.0,
          ),
        ),
        backgroundColor: const Color(0xFF2E7D32),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(16.0),
                  child: Image.file(
                    File(widget.imagePath),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              const SizedBox(height: 24.0),
              if (_isAnalyzing)
                const Center(
                  child: CircularProgressIndicator(
                    valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF2E7D32)),
                  ),
                )
              else
                CustomButton(
                  text: 'Analyser l\'Image',
                  onPressed: () => _analyzeImage(context),
                  icon: Icons.analytics,
                ),
            ],
          ),
        ),
      ),
    );
  }
} 