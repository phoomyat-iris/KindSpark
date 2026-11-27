import 'package:flutter/material.dart';
import 'package:flutter_application_1/role_select_screen.dart';
import 'package:flutter_application_1/app_theme.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const KindSparkApp());
}

class KindSparkApp extends StatelessWidget {
  const KindSparkApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'KindSpark',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.theme,
      home: const RoleSelectScreen(),
    );
  }
}
