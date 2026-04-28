import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import '../ui/root_shell.dart';

class DepressionTrackerApp extends StatelessWidget {
  const DepressionTrackerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Depression Tracker',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      home: const RootShell(),
    );
  }
}

