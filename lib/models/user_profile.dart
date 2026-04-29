class UserProfile {
  final String name;
  final double heightCm;
  final double weightKg;
  final int age;

  const UserProfile({
    this.name = '李炳辉',
    this.heightCm = 175,
    this.weightKg = 68,
    this.age = 22,
  });

  double get heightM => heightCm / 100;
  double get bmi => heightM > 0 ? weightKg / (heightM * heightM) : 0;

  String get bmiCategory {
    if (bmi < 18.5) return '偏瘦';
    if (bmi < 24) return '正常';
    if (bmi < 28) return '超重';
    return '肥胖';
  }

  String get bmiSuggestion {
    final bmiStr = bmi.toStringAsFixed(1);
    if (bmi < 18.5) {
      return '当前 BMI 为 $bmiStr，身体偏瘦，建议规律饮食，适当增加优质蛋白摄入，并配合基础力量训练。';
    } else if (bmi < 24) {
      return '当前 BMI 为 $bmiStr，身体状态正常，建议保持规律作息与中等强度运动，每周维持 3-5 次锻炼节奏。';
    } else if (bmi < 28) {
      return '当前 BMI 为 $bmiStr，体重略高，建议减少高糖高脂饮食，增加有氧运动频率，并保持稳定作息。';
    } else {
      return '当前 BMI 为 $bmiStr，已处于肥胖范围，建议尽快制定减脂计划，必要时咨询医生或营养师。';
    }
  }

  String get healthStatusDisplay {
    if (bmi < 18.5) return '偏瘦';
    if (bmi < 24) return '良好';
    if (bmi < 28) return '偏高';
    return '需关注';
  }

  Map<String, dynamic> toJson() => {
        'name': name,
        'heightCm': heightCm,
        'weightKg': weightKg,
        'age': age,
      };

  factory UserProfile.fromJson(Map<String, dynamic> json) {
    return UserProfile(
      name: json['name'] as String? ?? '李炳辉',
      heightCm: (json['heightCm'] as num?)?.toDouble() ?? 175,
      weightKg: (json['weightKg'] as num?)?.toDouble() ?? 68,
      age: json['age'] as int? ?? 22,
    );
  }

  UserProfile copyWith({
    String? name,
    double? heightCm,
    double? weightKg,
    int? age,
  }) {
    return UserProfile(
      name: name ?? this.name,
      heightCm: heightCm ?? this.heightCm,
      weightKg: weightKg ?? this.weightKg,
      age: age ?? this.age,
    );
  }
}
