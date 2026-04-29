import 'dart:collection';
import 'package:flutter/material.dart';
import '../models/sport_record.dart';
import '../models/monthly_stats.dart';
import '../data/mock_sport_records.dart';

class SportRecordProvider extends ChangeNotifier {
  final List<SportRecord> _records = [...mockSportRecords];

  UnmodifiableListView<SportRecord> get records =>
      UnmodifiableListView(_records);

  List<SportRecord> get recentRecords {
    final sorted = [..._records];
    sorted.sort((a, b) => b.startTime.compareTo(a.startTime));
    return sorted;
  }

  List<SportRecord> get recordsWithDistance =>
      _records.where((r) => r.hasDistance).toList();

  double get totalDistanceKm =>
      _records.fold(0.0, (sum, r) => sum + r.distanceKm);

  int get totalCaloriesBurned =>
      _records.fold(0, (sum, r) => sum + r.calories);

  int get totalDurationMinutes =>
      _records.fold(0, (sum, r) => sum + r.duration.inMinutes);

  int get totalCount => _records.length;

  Map<int, List<SportRecord>> get recordsByYear {
    final map = <int, List<SportRecord>>{};
    for (final r in _records) {
      map.putIfAbsent(r.startTime.year, () => []).add(r);
    }
    return map;
  }

  List<MonthlyStats> monthlyStatsForYear(int year) {
    final months =
        _records
            .where((r) => r.startTime.year == year)
            .map((r) => r.startTime.month)
            .toSet()
            .toList();
    months.sort((a, b) => b.compareTo(a));

    return months
        .map((m) => MonthlyStats.fromRecords(year, m, _records))
        .toList();
  }

  MonthlyStats currentMonthStats() {
    final now = DateTime.now();
    return MonthlyStats.fromRecords(now.year, now.month, _records);
  }

  int get monthlyGoalDays {
    final stats = currentMonthStats();
    return stats.count;
  }

  SportRecord? get recentRecord {
    if (_records.isEmpty) return null;
    return _records.reduce((a, b) => a.startTime.isAfter(b.startTime) ? a : b);
  }

  void addRecord(SportRecord record) {
    _records.add(record);
    notifyListeners();
  }

  void deleteRecord(String id) {
    _records.removeWhere((r) => r.id == id);
    notifyListeners();
  }
}
