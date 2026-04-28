import 'package:intl/intl.dart';

String dayKeyFromDate(DateTime dt) {
  final local = DateTime(dt.year, dt.month, dt.day);
  return DateFormat('yyyy-MM-dd').format(local);
}

DateTime dateFromDayKey(String key) {
  final parts = key.split('-');
  return DateTime(int.parse(parts[0]), int.parse(parts[1]), int.parse(parts[2]));
}

