import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'app/app.dart';
import 'providers/auth_provider.dart';
import 'providers/sport_record_provider.dart';
import 'providers/user_profile_provider.dart';
import 'providers/daily_health_provider.dart';
import 'providers/diet_record_provider.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => SportRecordProvider()),
        ChangeNotifierProvider(create: (_) => UserProfileProvider()),
        ChangeNotifierProvider(create: (_) => DailyHealthProvider()),
        ChangeNotifierProvider(create: (_) => DietRecordProvider()),
      ],
      child: const MyApp(),
    ),
  );
}
