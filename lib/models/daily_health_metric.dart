class DailyHealthMetric {
  final DateTime date;
  final int steps;
  final int activeCalories;
  final int exerciseMinutes;
  final int waterMl;
  final double sleepHours;
  final int stepGoal;

  const DailyHealthMetric({
    required this.date,
    this.steps = 0,
    this.activeCalories = 0,
    this.exerciseMinutes = 0,
    this.waterMl = 0,
    this.sleepHours = 0,
    this.stepGoal = 10000,
  });

  double get stepProgress => stepGoal > 0 ? steps / stepGoal : 0;
  int get remainingSteps => (stepGoal - steps).clamp(0, stepGoal);
  String get progressPercent => '${(stepProgress * 100).toInt()}%';
  bool get goalReached => steps >= stepGoal;

  Map<String, dynamic> toJson() => {
        'date': date.toIso8601String(),
        'steps': steps,
        'activeCalories': activeCalories,
        'exerciseMinutes': exerciseMinutes,
        'waterMl': waterMl,
        'sleepHours': sleepHours,
        'stepGoal': stepGoal,
      };

  factory DailyHealthMetric.fromJson(Map<String, dynamic> json) {
    return DailyHealthMetric(
      date: DateTime.parse(json['date'] as String),
      steps: json['steps'] as int? ?? 0,
      activeCalories: json['activeCalories'] as int? ?? 0,
      exerciseMinutes: json['exerciseMinutes'] as int? ?? 0,
      waterMl: json['waterMl'] as int? ?? 0,
      sleepHours: (json['sleepHours'] as num?)?.toDouble() ?? 0,
      stepGoal: json['stepGoal'] as int? ?? 10000,
    );
  }
}
