import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/user_profile.dart';

class UserProfileProvider extends ChangeNotifier {
  UserProfile _profile = const UserProfile();
  bool _initialized = false;

  UserProfile get profile => _profile;
  bool get initialized => _initialized;

  UserProfileProvider() {
    _loadFromPrefs();
  }

  Future<void> _loadFromPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    final name = prefs.getString('profile_name') ?? '李炳辉';
    final height = prefs.getDouble('profile_heightCm') ?? 175;
    final weight = prefs.getDouble('profile_weightKg') ?? 68;
    final age = prefs.getInt('profile_age') ?? 22;

    _profile = UserProfile(
      name: name,
      heightCm: height,
      weightKg: weight,
      age: age,
    );
    _initialized = true;
    notifyListeners();
  }

  Future<void> updateProfile(UserProfile newProfile) async {
    _profile = newProfile;
    notifyListeners();

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('profile_name', newProfile.name);
    await prefs.setDouble('profile_heightCm', newProfile.heightCm);
    await prefs.setDouble('profile_weightKg', newProfile.weightKg);
    await prefs.setInt('profile_age', newProfile.age);
  }
}
