import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive/hive.dart';

import 'package:depression_tracker/app/app.dart';
import 'package:depression_tracker/data/storage_service.dart';

void main() {
  setUpAll(() async {
    final dir = await Directory.systemTemp.createTemp('depression_tracker_test_');
    Hive.init(dir.path);
    await StorageService.instance.init();
  });

  testWidgets('App launches', (WidgetTester tester) async {
    await tester.pumpWidget(const DepressionTrackerApp());
    await tester.pumpAndSettle();

    expect(find.text('Dashboard'), findsOneWidget);
  });
}
