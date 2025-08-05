class Dish {
  final String id;
  final String name;
  final String nameFr;
  final String imageUrl;
  final Nutrition nutrition;
  final DateTime timestamp;

  Dish({
    required this.id,
    required this.name,
    required this.nameFr,
    required this.imageUrl,
    required this.nutrition,
    required this.timestamp,
  });

  factory Dish.fromJson(Map<String, dynamic> json) {
    return Dish(
      id: json['id'] as String,
      name: json['name'] as String,
      nameFr: json['nameFr'] as String,
      imageUrl: json['imageUrl'] as String,
      nutrition: Nutrition.fromJson(json['nutrition']),
      timestamp: DateTime.parse(json['timestamp'] as String),
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'nameFr': nameFr,
    'imageUrl': imageUrl,
    'nutrition': nutrition.toJson(),
    'timestamp': timestamp.toIso8601String(),
  };
}

class Nutrition {
  final double calories;
  final double proteins;
  final double fats;
  final double carbs;

  Nutrition({
    required this.calories,
    required this.proteins,
    required this.fats,
    required this.carbs,
  });

  factory Nutrition.fromJson(Map<String, dynamic> json) {
    return Nutrition(
      calories: json['calories'] as double,
      proteins: json['proteins'] as double,
      fats: json['fats'] as double,
      carbs: json['carbs'] as double,
    );
  }

  Map<String, dynamic> toJson() => {
    'calories': calories,
    'proteins': proteins,
    'fats': fats,
    'carbs': carbs,
  };
} 