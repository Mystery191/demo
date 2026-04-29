import 'package:flutter/material.dart';

enum MealType { breakfast, lunch, dinner }

class DietRecord {
  final String id;
  final MealType mealType;
  final DateTime time;
  final String foodItems;
  final int calories;

  const DietRecord({
    required this.id,
    required this.mealType,
    required this.time,
    required this.foodItems,
    required this.calories,
  });

  String get mealTypeLabel {
    switch (mealType) {
      case MealType.breakfast:
        return '早餐';
      case MealType.lunch:
        return '午餐';
      case MealType.dinner:
        return '晚餐';
    }
  }

  Color get mealColor {
    switch (mealType) {
      case MealType.breakfast:
        return Colors.orange;
      case MealType.lunch:
        return Colors.green;
      case MealType.dinner:
        return Colors.blue;
    }
  }

  String get timeText {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final recordDate = DateTime(time.year, time.month, time.day);
    final diff = today.difference(recordDate).inDays;

    final hour = time.hour.toString().padLeft(2, '0');
    final minute = time.minute.toString().padLeft(2, '0');

    if (diff == 0) return '今天 $hour:$minute';
    if (diff == 1) return '昨天 $hour:$minute';
    return '${time.month}/${time.day} $hour:$minute';
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'mealType': mealType.name,
        'time': time.toIso8601String(),
        'foodItems': foodItems,
        'calories': calories,
      };

  factory DietRecord.fromJson(Map<String, dynamic> json) {
    return DietRecord(
      id: json['id'] as String,
      mealType: MealType.values.firstWhere(
        (e) => e.name == json['mealType'],
        orElse: () => MealType.breakfast,
      ),
      time: DateTime.parse(json['time'] as String),
      foodItems: json['foodItems'] as String,
      calories: json['calories'] as int,
    );
  }
}
