import 'package:flutter/material.dart';
// 运动记录模型
enum SportSourceType {
  manual,
  garmin,
  huaweiHealth,
  appleHealth,
  xiaomiHealth,
  other,
}

class SportRecord {
  final String id;
  final String title;
  final String sportLabel;

  final String sourceDevice;
  final String sourceAccount;
  final String location;
  final DateTime startTime;
  final Duration duration;
  final double distanceKm;

  final int avgHeartRate;
  final int maxHeartRate;
  final int avgCadence;
  final int maxCadence;
  final int avgStrideLengthCm;
  final int totalAscentM;
  final int steps;
  final int calories;
  final int bestKmPaceSeconds;

  final List<SplitItem> splits;
  final List<int> cadenceSeries;
  final List<int> heartRateSeries;
  final List<double> altitudeSeries;

  final String note;
  final IconData icon;
  final Color color;
  final SportSourceType sourceType;
  final String? sourceRecordId;
  final DateTime? syncTime;
  final DateTime createdAt;
  final DateTime updatedAt;
  final bool isSynced;

  const SportRecord({
    required this.id,
    required this.title,
    required this.sportLabel,
    required this.sourceDevice,
    required this.sourceAccount,
    required this.location,
    required this.startTime,
    required this.duration,
    required this.distanceKm,
    required this.avgHeartRate,
    required this.maxHeartRate,
    required this.avgCadence,
    required this.maxCadence,
    required this.avgStrideLengthCm,
    required this.totalAscentM,
    required this.steps,
    required this.calories,
    required this.bestKmPaceSeconds,
    required this.splits,
    required this.cadenceSeries,
    required this.heartRateSeries,
    required this.altitudeSeries,
    required this.note,
    required this.icon,
    required this.color,

    // 新增字段，给默认值，避免你现在其他地方全部报错
    this.sourceType = SportSourceType.manual,
    this.sourceRecordId,
    this.syncTime,
    DateTime? createdAt,
    DateTime? updatedAt,
    this.isSynced = false,
  })  : createdAt = createdAt ?? startTime,
        updatedAt = updatedAt ?? startTime;

  bool get hasDistance => distanceKm > 0;

  String get startTimeText {
    final y = startTime.year;
    final m = startTime.month.toString().padLeft(2, '0');
    final d = startTime.day.toString().padLeft(2, '0');
    final h = startTime.hour.toString().padLeft(2, '0');
    final min = startTime.minute.toString().padLeft(2, '0');
    return '$y-$m-$d $h:$min';
  }

  String get durationText {
    final hours = duration.inHours;
    final minutes = (duration.inMinutes % 60).toString().padLeft(2, '0');
    final seconds = (duration.inSeconds % 60).toString().padLeft(2, '0');

    if (hours > 0) {
      return '$hours:$minutes:$seconds';
    }
    return '${duration.inMinutes.toString().padLeft(2, '0')}:$seconds';
  }

  int get avgPaceSeconds {
    if (!hasDistance) return 0;
    return (duration.inSeconds / distanceKm).round();
  }

  String get avgPaceText => formatPace(avgPaceSeconds);

  String get bestKmPaceText => formatPace(bestKmPaceSeconds);

  String get sourceTypeText {
    switch (sourceType) {
      case SportSourceType.manual:
        return '手动录入';
      case SportSourceType.garmin:
        return 'Garmin';
      case SportSourceType.huaweiHealth:
        return '华为运动健康';
      case SportSourceType.appleHealth:
        return 'Apple Health';
      case SportSourceType.xiaomiHealth:
        return '小米运动健康';
      case SportSourceType.other:
        return '其他来源';
    }
  }

  String get syncStatusText => isSynced ? '已同步' : '未同步';

  SportRecord copyWith({
    String? id,
    String? title,
    String? sportLabel,
    String? sourceDevice,
    String? sourceAccount,
    String? location,
    DateTime? startTime,
    Duration? duration,
    double? distanceKm,
    int? avgHeartRate,
    int? maxHeartRate,
    int? avgCadence,
    int? maxCadence,
    int? avgStrideLengthCm,
    int? totalAscentM,
    int? steps,
    int? calories,
    int? bestKmPaceSeconds,
    List<SplitItem>? splits,
    List<int>? cadenceSeries,
    List<int>? heartRateSeries,
    List<double>? altitudeSeries,
    String? note,
    IconData? icon,
    Color? color,
    SportSourceType? sourceType,
    String? sourceRecordId,
    DateTime? syncTime,
    DateTime? createdAt,
    DateTime? updatedAt,
    bool? isSynced,
  }) {
    return SportRecord(
      id: id ?? this.id,
      title: title ?? this.title,
      sportLabel: sportLabel ?? this.sportLabel,
      sourceDevice: sourceDevice ?? this.sourceDevice,
      sourceAccount: sourceAccount ?? this.sourceAccount,
      location: location ?? this.location,
      startTime: startTime ?? this.startTime,
      duration: duration ?? this.duration,
      distanceKm: distanceKm ?? this.distanceKm,
      avgHeartRate: avgHeartRate ?? this.avgHeartRate,
      maxHeartRate: maxHeartRate ?? this.maxHeartRate,
      avgCadence: avgCadence ?? this.avgCadence,
      maxCadence: maxCadence ?? this.maxCadence,
      avgStrideLengthCm: avgStrideLengthCm ?? this.avgStrideLengthCm,
      totalAscentM: totalAscentM ?? this.totalAscentM,
      steps: steps ?? this.steps,
      calories: calories ?? this.calories,
      bestKmPaceSeconds: bestKmPaceSeconds ?? this.bestKmPaceSeconds,
      splits: splits ?? this.splits,
      cadenceSeries: cadenceSeries ?? this.cadenceSeries,
      heartRateSeries: heartRateSeries ?? this.heartRateSeries,
      altitudeSeries: altitudeSeries ?? this.altitudeSeries,
      note: note ?? this.note,
      icon: icon ?? this.icon,
      color: color ?? this.color,
      sourceType: sourceType ?? this.sourceType,
      sourceRecordId: sourceRecordId ?? this.sourceRecordId,
      syncTime: syncTime ?? this.syncTime,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      isSynced: isSynced ?? this.isSynced,
    );
  }

  static String formatPace(int totalSeconds) {
    if (totalSeconds <= 0) return '--';
    final min = totalSeconds ~/ 60;
    final sec = (totalSeconds % 60).toString().padLeft(2, '0');
    return '$min\'$sec"';
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'sportLabel': sportLabel,
      'sourceDevice': sourceDevice,
      'sourceAccount': sourceAccount,
      'location': location,
      'startTime': startTime.toIso8601String(),
      'durationSeconds': duration.inSeconds,
      'distanceKm': distanceKm,
      'avgHeartRate': avgHeartRate,
      'maxHeartRate': maxHeartRate,
      'avgCadence': avgCadence,
      'maxCadence': maxCadence,
      'avgStrideLengthCm': avgStrideLengthCm,
      'totalAscentM': totalAscentM,
      'steps': steps,
      'calories': calories,
      'bestKmPaceSeconds': bestKmPaceSeconds,
      'splits': splits.map((s) => s.toJson()).toList(),
      'cadenceSeries': cadenceSeries,
      'heartRateSeries': heartRateSeries,
      'altitudeSeries': altitudeSeries,
      'note': note,
      'sourceType': sourceType.name,
      'sourceRecordId': sourceRecordId,
      'syncTime': syncTime?.toIso8601String(),
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
      'isSynced': isSynced,
    };
  }

  factory SportRecord.fromJson(Map<String, dynamic> json) {
    return SportRecord(
      id: json['id'] as String,
      title: json['title'] as String,
      sportLabel: json['sportLabel'] as String,
      sourceDevice: json['sourceDevice'] as String,
      sourceAccount: json['sourceAccount'] as String,
      location: json['location'] as String,
      startTime: DateTime.parse(json['startTime'] as String),
      duration: Duration(seconds: json['durationSeconds'] as int),
      distanceKm: (json['distanceKm'] as num).toDouble(),
      avgHeartRate: json['avgHeartRate'] as int,
      maxHeartRate: json['maxHeartRate'] as int,
      avgCadence: json['avgCadence'] as int,
      maxCadence: json['maxCadence'] as int,
      avgStrideLengthCm: json['avgStrideLengthCm'] as int,
      totalAscentM: json['totalAscentM'] as int,
      steps: json['steps'] as int,
      calories: json['calories'] as int,
      bestKmPaceSeconds: json['bestKmPaceSeconds'] as int,
      splits: (json['splits'] as List<dynamic>)
          .map((e) => SplitItem.fromJson(e as Map<String, dynamic>))
          .toList(),
      cadenceSeries: (json['cadenceSeries'] as List<dynamic>).cast<int>(),
      heartRateSeries: (json['heartRateSeries'] as List<dynamic>).cast<int>(),
      altitudeSeries: (json['altitudeSeries'] as List<dynamic>)
          .map((e) => (e as num).toDouble())
          .toList(),
      note: json['note'] as String,
      icon: Icons.directions_run,
      color: Colors.green,
      sourceType: SportSourceType.values.firstWhere(
        (e) => e.name == json['sourceType'],
        orElse: () => SportSourceType.manual,
      ),
      sourceRecordId: json['sourceRecordId'] as String?,
      syncTime: json['syncTime'] != null
          ? DateTime.parse(json['syncTime'] as String)
          : null,
      createdAt: json['createdAt'] != null
          ? DateTime.parse(json['createdAt'] as String)
          : null,
      updatedAt: json['updatedAt'] != null
          ? DateTime.parse(json['updatedAt'] as String)
          : null,
      isSynced: json['isSynced'] as bool? ?? false,
    );
  }
}

class SplitItem {
  final int kmIndex;
  final int paceSeconds;
  final Duration cumulativeTime;

  const SplitItem({
    required this.kmIndex,
    required this.paceSeconds,
    required this.cumulativeTime,
  });

  String get paceText => SportRecord.formatPace(paceSeconds);

  String get cumulativeTimeText {
    final minutes = cumulativeTime.inMinutes.toString().padLeft(2, '0');
    final seconds =
        (cumulativeTime.inSeconds % 60).toString().padLeft(2, '0');
    return '$minutes:$seconds';
  }

  Map<String, dynamic> toJson() => {
        'kmIndex': kmIndex,
        'paceSeconds': paceSeconds,
        'cumulativeTimeSeconds': cumulativeTime.inSeconds,
      };

  factory SplitItem.fromJson(Map<String, dynamic> json) {
    return SplitItem(
      kmIndex: json['kmIndex'] as int,
      paceSeconds: json['paceSeconds'] as int,
      cumulativeTime: Duration(
        seconds: json['cumulativeTimeSeconds'] as int,
      ),
    );
  }
}