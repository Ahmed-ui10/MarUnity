import 'package:flutter/material.dart';

// All conversion types supported by the app
enum UnitType {
  length,
  mass,
  temperature,
  speed,
  force,
  pressure,
  density,
  area,
  volume,
  time,
  energy,
  torque,
  digital,
  fuel,
  power,
  substance,
  angle,
  numeralSystem,
  currency,
  gold,
}

// Category data model (e.g., Length has meters, feet, etc.)
class ConverterCategory {
  final String id;
  final String title;
  final String titleAr;
  final String icon;
  final UnitType type;
  final List<String> units; // English unit codes (used in conversion logic)
  final List<String> unitsAr; // Arabic names (for UI)

  const ConverterCategory({
    required this.id,
    required this.title,
    required this.titleAr,
    required this.icon,
    required this.type,
    required this.units,
    required this.unitsAr,
  });

  // Search keywords (category names + unit names)
  List<String> get searchKeywords => [
        title.toLowerCase(),
        titleAr,
        ...units.map((u) => u.toLowerCase()),
        ...unitsAr,
      ];
}
