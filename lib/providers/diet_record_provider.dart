import 'dart:collection';
import 'package:flutter/material.dart';
import '../models/diet_record.dart';

class DietRecordProvider extends ChangeNotifier {
  final List<DietRecord> _records = [
    DietRecord(
      id: 'diet_001',
      mealType: MealType.breakfast,
      time: DateTime(2026, 4, 28, 8, 10),
      foodItems: '全麦面包、鸡蛋、牛奶',
      calories: 420,
    ),
    DietRecord(
      id: 'diet_002',
      mealType: MealType.lunch,
      time: DateTime(2026, 4, 28, 12, 30),
      foodItems: '米饭、鸡胸肉、西兰花',
      calories: 680,
    ),
    DietRecord(
      id: 'diet_003',
      mealType: MealType.dinner,
      time: DateTime(2026, 4, 27, 18, 40),
      foodItems: '杂粮粥、清蒸鱼、时蔬',
      calories: 530,
    ),
  ];

  UnmodifiableListView<DietRecord> get records =>
      UnmodifiableListView(_records);

  List<DietRecord> getTodayMeals() {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    return _records.where((r) {
      final rd = DateTime(r.time.year, r.time.month, r.time.day);
      return rd == today;
    }).toList();
  }

  void addMeal(DietRecord meal) {
    _records.add(meal);
    notifyListeners();
  }

  void deleteMeal(String id) {
    _records.removeWhere((m) => m.id == id);
    notifyListeners();
  }
}
