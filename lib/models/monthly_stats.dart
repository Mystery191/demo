import 'sport_record.dart';

class MonthlyStats {
  final int year;
  final int month;
  final double distanceKm;
  final int count;
  final int durationMinutes;
  final double maxDistance;

  const MonthlyStats({
    required this.year,
    required this.month,
    this.distanceKm = 0,
    this.count = 0,
    this.durationMinutes = 0,
    this.maxDistance = 0,
  });

  String get monthLabel => '$month月';

  factory MonthlyStats.fromRecords(int year, int month, List<SportRecord> records) {
    final monthRecords = records
        .where((r) => r.startTime.year == year && r.startTime.month == month)
        .toList();

    if (monthRecords.isEmpty) {
      return MonthlyStats(year: year, month: month);
    }

    final distance = monthRecords.fold(0.0, (sum, r) => sum + r.distanceKm);
    final duration = monthRecords.fold(0, (sum, r) => sum + r.duration.inMinutes);
    final maxDist = monthRecords.map((r) => r.distanceKm).reduce((a, b) => a > b ? a : b);

    return MonthlyStats(
      year: year,
      month: month,
      distanceKm: distance,
      count: monthRecords.length,
      durationMinutes: duration,
      maxDistance: maxDist,
    );
  }
}
