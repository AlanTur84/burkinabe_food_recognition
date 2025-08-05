import 'dart:convert';
import 'dart:io';
import 'package:flutter/services.dart';
import 'package:image/image.dart' as img;
import 'package:tflite_flutter/tflite_flutter.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:flutter/foundation.dart';

class FoodRecognitionService {
  static final FoodRecognitionService _instance = FoodRecognitionService._internal();
  factory FoodRecognitionService() => _instance;
  FoodRecognitionService._internal();

  late Interpreter _interpreter;
  late List<dynamic> _nutritionalInfo;
  final FlutterTts _flutterTts = FlutterTts();
  bool _isInitialized = false;

  bool get isInitialized => _isInitialized;

  Future<void> initialize() async {
    if (_isInitialized) return;

    try {
      debugPrint('Initializing FoodRecognitionService...');
      
      // Load TFLite model with custom options for better performance
      final options = InterpreterOptions()
        ..threads = 4
        ..useNnApiForAndroid = true;
      
      debugPrint('Loading TFLite model...');
      _interpreter = await Interpreter.fromAsset(
        'assets/mobilenetv2_burkinabe_food.tflite',
        options: options,
      );
      debugPrint('TFLite model loaded successfully');
      
      // Load nutritional info JSON
      debugPrint('Loading nutritional info...');
      final String jsonString = await rootBundle.loadString('assets/nutritional_info_ordered.json');
      _nutritionalInfo = json.decode(jsonString);
      debugPrint('Nutritional info loaded successfully');

      // Initialize TTS with French
      try {
        debugPrint('Initializing TTS...');
        final List<dynamic>? languages = await _flutterTts.getLanguages;
        final bool hasFrench = languages?.any((lang) => lang.toString().toLowerCase().contains('fr')) ?? false;
        
        if (!hasFrench) {
          throw Exception('French language not available for TTS');
        }
        
        await _flutterTts.setLanguage('fr-FR');
        await _flutterTts.setSpeechRate(0.8);
        await _flutterTts.setVolume(1.0);
        await _flutterTts.setPitch(1.0);
        debugPrint('TTS initialized successfully');
      } catch (ttsError) {
        debugPrint('Warning: TTS initialization failed: $ttsError');
        // Continue without TTS functionality
      }
      
      _isInitialized = true;
      debugPrint('FoodRecognitionService initialized successfully');
    } catch (e) {
      debugPrint('Error initializing FoodRecognitionService: $e');
      throw Exception('Failed to initialize food recognition service: $e');
    }
  }

  Future<Map<String, dynamic>> recognizeFood(String imagePath) async {
    if (!_isInitialized) {
      throw Exception('FoodRecognitionService not initialized');
    }

    try {
      // Read and preprocess image
      final imageData = await _preprocessImage(imagePath);
      
      // Get input and output tensor shapes
      final inputShape = _interpreter.getInputTensor(0).shape;
      final outputShape = _interpreter.getOutputTensor(0).shape;
      
      debugPrint('Input tensor shape: $inputShape');
      debugPrint('Output tensor shape: $outputShape');
      debugPrint('Image data length: ${imageData.length}');
      
      // Validate input shape
      final expectedInputSize = inputShape.reduce((a, b) => a * b);
      if (imageData.length != expectedInputSize) {
        throw Exception('Input size mismatch. Expected: $expectedInputSize, Got: ${imageData.length}');
      }
      
      // Create output array with correct shape [1, 19]
      final outputSize = outputShape.reduce((a, b) => a * b);
      final outputArray = Float32List(outputSize);
      
      debugPrint('Expected output size: $outputSize');
      debugPrint('Output shape: $outputShape');
      
      // Create input tensor with proper shape [1, 224, 224, 3]
      List<List<List<List<double>>>> inputTensor = [];
      List<List<List<double>>> image3D = [];
      
      int pixelIndex = 0;
      for (int y = 0; y < 224; y++) {
        List<List<double>> row = [];
        for (int x = 0; x < 224; x++) {
          List<double> pixel = [
            imageData[pixelIndex++],
            imageData[pixelIndex++],
            imageData[pixelIndex++],
          ];
          row.add(pixel);
        }
        image3D.add(row);
      }
      inputTensor.add(image3D);
      
      // Create output tensor with shape [1, 19]
      List<List<double>> outputTensor = [List<double>.filled(19, 0.0)];
      
      // Run inference
      debugPrint('Running inference...');
      _interpreter.run(inputTensor, outputTensor);
      debugPrint('Inference completed successfully');
      
      // Get predicted index (0-based) - handle the [1, 19] shape
      final results = outputTensor[0]; // Get the first (and only) batch
      final predictedIndex = results.indexOf(results.reduce((curr, next) => curr > next ? curr : next));
      
      debugPrint('Predicted index: $predictedIndex');
      debugPrint('Confidence: ${results[predictedIndex]}');
      debugPrint('All results: $results');
      
      // Map 0-based index to array index (JSON is 0-indexed)
      final int arrayIndex = predictedIndex;
      
      // Get nutritional info from array
      if (arrayIndex >= _nutritionalInfo.length) {
        throw Exception('Predicted food index out of range');
      }
      
      final foodInfo = _nutritionalInfo[arrayIndex] as Map<String, dynamic>;
      final nutrition = foodInfo['nutrition'] as Map<String, dynamic>;

      // Speak the result in French
      final String textToSpeak = 'Le plat reconnu est ${foodInfo['dish_name']}, ${nutrition['calories_kcal']} calories';
      await _flutterTts.speak(textToSpeak);

      return {
        'name': foodInfo['dish_name'],
        'calories': nutrition['calories_kcal'],
        'proteins': nutrition['protein_g'],
        'fats': nutrition['fat_g'],
        'carbohydrates': nutrition['carbohydrates_g'],
        'confidence': results[predictedIndex],
      };
    } catch (e) {
      debugPrint('Error during food recognition: $e');
      throw Exception('Error during food recognition: $e');
    }
  }

  Future<Float32List> _preprocessImage(String imagePath) async {
    final File imageFile = File(imagePath);
    final img.Image? image = img.decodeImage(await imageFile.readAsBytes());
    
    if (image == null) {
      throw Exception('Failed to load image');
    }

    debugPrint('Original image size: ${image.width}x${image.height}');

    // Resize to 224x224
    final img.Image resizedImage = img.copyResize(
      image,
      width: 224,
      height: 224,
      interpolation: img.Interpolation.linear,
    );

    debugPrint('Resized image size: ${resizedImage.width}x${resizedImage.height}');

    // Convert to float array with ImageNet preprocessing
    // MobileNetV2 typically uses ImageNet mean and std normalization
    final Float32List normalizedData = Float32List(1 * 224 * 224 * 3);
    int pixelIndex = 0;
    
    // ImageNet mean values for RGB channels
    const List<double> mean = [0.485, 0.456, 0.406];
    const List<double> std = [0.229, 0.224, 0.225];
    
    for (int y = 0; y < resizedImage.height; y++) {
      for (int x = 0; x < resizedImage.width; x++) {
        final pixel = resizedImage.getPixel(x, y);
        
        // Normalize to [0, 1] first, then apply ImageNet normalization
        final double r = (pixel.r / 255.0 - mean[0]) / std[0];
        final double g = (pixel.g / 255.0 - mean[1]) / std[1];
        final double b = (pixel.b / 255.0 - mean[2]) / std[2];
        
        normalizedData[pixelIndex++] = r;
        normalizedData[pixelIndex++] = g;
        normalizedData[pixelIndex++] = b;
      }
    }

    debugPrint('Preprocessed image data length: ${normalizedData.length}');
    return normalizedData;
  }

  Future<void> dispose() async {
    try {
      _interpreter.close();
      await _flutterTts.stop();
      _isInitialized = false;
    } catch (e) {
      debugPrint('Error during disposal: $e');
    }
  }
} 