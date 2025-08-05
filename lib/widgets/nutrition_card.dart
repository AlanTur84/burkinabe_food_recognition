import 'package:flutter/material.dart';
import '../models/dish.dart';

class NutritionCard extends StatelessWidget {
  final Nutrition nutrition;

  const NutritionCard({
    super.key,
    required this.nutrition,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Card(
      elevation: 4.0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16.0),
      ),
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              theme.colorScheme.primary.withAlpha(13),
              theme.colorScheme.surface,
            ],
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(
                    Icons.restaurant,
                    color: theme.colorScheme.primary,
                    size: 28.0,
                  ),
                  const SizedBox(width: 10.0),
                  Expanded(
                    child: Text(
                      'Information Nutritionnelle',
                      style: theme.textTheme.titleMedium?.copyWith(
                        color: theme.colorScheme.primary,
                        fontWeight: FontWeight.bold,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20.0),
              _buildNutritionGrid(theme),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNutritionGrid(ThemeData theme) {
    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      mainAxisSpacing: 12.0,
      crossAxisSpacing: 12.0,
      childAspectRatio: 1.8,
      children: [
        _buildNutritionItem(
          theme,
          'Calories',
          '${nutrition.calories.toStringAsFixed(1)}\nkcal',
          Icons.local_fire_department,
          theme.colorScheme.error.withAlpha(26),
          theme.colorScheme.error,
        ),
        _buildNutritionItem(
          theme,
          'Protéines',
          '${nutrition.proteins.toStringAsFixed(1)}\ng',
          Icons.fitness_center,
          theme.colorScheme.primary.withAlpha(26),
          theme.colorScheme.primary,
        ),
        _buildNutritionItem(
          theme,
          'Lipides',
          '${nutrition.fats.toStringAsFixed(1)}\ng',
          Icons.opacity,
          theme.colorScheme.secondary.withAlpha(26),
          theme.colorScheme.secondary,
        ),
        _buildNutritionItem(
          theme,
          'Glucides',
          '${nutrition.carbs.toStringAsFixed(1)}\ng',
          Icons.grain,
          theme.colorScheme.tertiary.withAlpha(26),
          theme.colorScheme.tertiary,
        ),
      ],
    );
  }

  Widget _buildNutritionItem(
    ThemeData theme,
    String label,
    String value,
    IconData icon,
    Color backgroundColor,
    Color iconColor,
  ) {
    return Container(
      padding: const EdgeInsets.all(10.0),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(12.0),
        border: Border.all(
          color: iconColor.withAlpha(77),
          width: 1.0,
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, color: iconColor, size: 18.0),
              const SizedBox(width: 6.0),
              Flexible(
                child: Text(
                  label,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onSurface,
                    fontWeight: FontWeight.w500,
                  ),
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.center,
                ),
              ),
            ],
          ),
          const SizedBox(height: 6.0),
          Text(
            value,
            textAlign: TextAlign.center,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurface,
              fontWeight: FontWeight.bold,
              height: 1.1,
            ),
          ),
        ],
      ),
    );
  }
} 