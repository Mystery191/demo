import 'package:flutter/material.dart';
import '../models/daily_health_metric.dart';

class DailyHealthProvider extends ChangeNotifier {
  DailyHealthMetric _todayMetrics = DailyHealthMetric(
    date: DateTime.now(),
    steps: 8246,
    activeCalories: 356,
    exerciseMinutes: 48,
    waterMl: 1200,
    sleepHours: 7.5,
    stepGoal: 10000,
  );

  DailyHealthMetric get todayMetrics => _todayMetrics;

  void updateSteps(int steps) {
    _todayMetrics = DailyHealthMetric(
      date: _todayMetrics.date,
      steps: steps,
      activeCalories: _todayMetrics.activeCalories,
      exerciseMinutes: _todayMetrics.exerciseMinutes,
      waterMl: _todayMetrics.waterMl,
      sleepHours: _todayMetrics.sleepHours,
      stepGoal: _todayMetrics.stepGoal,
    );
    notifyListeners();
  }
}
