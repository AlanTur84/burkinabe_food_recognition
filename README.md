# 🍽️ DUMUNIA - Burkinabe Food Recognition App

A Flutter mobile application that uses TensorFlow Lite to recognize and provide nutritional information for traditional Burkinabe dishes.

## 📱 Features

- **Food Recognition**: AI-powered image recognition using TensorFlow Lite
- **Nutritional Information**: Detailed nutritional data for 19 traditional Burkinabe dishes
- **French Language Support**: Complete French interface and text-to-speech
- **Camera Integration**: Take photos directly from the app
- **Beautiful UI**: Modern Material Design 3 interface
- **Offline Capability**: Works without internet connection

## 🍲 Supported Dishes

The app recognizes 19 traditional Burkinabe dishes including:
- Alloco (Fried Plantains)
- Babenda (Leaf Stew)
- Beignet (Bean Fritters)
- Benga (Bean Dish)
- Brochette (Grilled Meat)
- Chenille (Caterpillars)
- Degue (Millet Yogurt Dessert)
- Galette (Millet Cakes)
- Gapal (Millet Drink)
- Gonre (Cereal Dish)
- Koom (Millet Ginger Drink)
- Mafe (Peanut Stew)
- Poulet (Grilled Chicken)
- Riz Gras (Fat Rice)
- And more...

## 🛠️ Technical Stack

- **Framework**: Flutter 3.2.3+
- **AI Model**: TensorFlow Lite (MobileNetV2)
- **Image Processing**: Image package
- **Text-to-Speech**: Flutter TTS
- **Camera**: Camera plugin
- **Platform**: Android (API 21+)

## 📋 Requirements

- Flutter SDK 3.2.3 or higher
- Dart SDK 3.0.0 or higher
- Android Studio / VS Code
- Android device or emulator (API 21+)

## 🚀 Installation

1. **Clone the repository**
   ```bash
   git clone https://github.com/AlanTur84/burkinabe_food_recognition.git
   cd burkinabe_food_recognition
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Run the app**
   ```bash
   flutter run
   ```

## 📦 Building for Release

### Debug APK
```bash
flutter build apk --debug
```

### Release APK
```bash
flutter build apk --release
```

The release APK will be located at: `build/app/outputs/flutter-apk/app-release.apk`

## 🏗️ Project Structure

```
lib/
├── main.dart                 # App entry point
├── models/
│   └── dish.dart            # Data models
├── screens/
│   ├── home_screen.dart     # Main screen
│   ├── camera_screen.dart   # Camera preview
│   └── results_screen.dart  # Results display
├── services/
│   └── food_recognition_service.dart  # AI service
└── widgets/
    ├── custom_button.dart   # Reusable button
    └── nutrition_card.dart  # Nutrition display
```

## 🧠 AI Model

- **Model**: MobileNetV2 trained on Burkinabe food dataset
- **Input**: 224x224 RGB images
- **Output**: 19-class classification
- **Preprocessing**: ImageNet normalization
- **Performance**: Optimized for mobile devices

## 📊 Nutritional Data

Each dish includes detailed nutritional information:
- Calories (kcal)
- Proteins (g)
- Fats (g)
- Carbohydrates (g)
- Sugars (g)
- Dietary Fiber (g)
- Sodium (mg)

## 🌍 Localization

- **Language**: French
- **Region**: Burkina Faso
- **Text-to-Speech**: French voice synthesis

## 🔧 Configuration

### TensorFlow Lite Settings
- Threads: 4
- NNAPI: Enabled for Android
- Model: `assets/mobilenetv2_burkinabe_food.tflite`

### ProGuard Rules
The app includes optimized ProGuard rules for release builds to ensure TensorFlow Lite compatibility.

## 📱 Screenshots

[Add screenshots here when available]

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 🙏 Acknowledgments

- TensorFlow Lite team for the mobile AI framework
- Flutter team for the amazing cross-platform framework
- The people of Burkina Faso for their rich culinary heritage
- All contributors and testers

## 📞 Contact

- **Developer**: [Moumouni SAWADOGO]
- **Email**: [moumounisawadogo3084@gmail.com]
- **GitHub**: [github.com/AlanTur84]

## 📈 Version History

- **v1.0.3** - Fixed UI overflow issues, improved error handling
- **v1.0.2** - Fixed JSON parsing and TensorFlow Lite integration
- **v1.0.1** - Initial release with basic functionality
- **v1.0.0** - Project initialization

---

Made with ❤️ for Burkina Faso
