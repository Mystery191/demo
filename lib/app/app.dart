import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';
import '../pages/login/login_page.dart';
import '../widgets/main_tab_page.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '运动健康App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: Consumer<AuthProvider>(
        builder: (context, auth, _) {
          if (!auth.initialized) {
            return const Scaffold(
              backgroundColor: Color(0xFF062B63),
              body: Center(
                child: CircularProgressIndicator(color: Colors.white),
              ),
            );
          }
          return auth.isLoggedIn ? const MainTabPage() : const LoginPage();
        },
      ),
    );
  }
}
