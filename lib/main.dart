import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'app/app.dart';
import 'data/storage_service.dart';
import 'services/ai_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await AIService.init();
  await Hive.initFlutter();
  await StorageService.instance.init();
  runApp(const ProviderScope(child: DepressionTrackerApp()));
}
