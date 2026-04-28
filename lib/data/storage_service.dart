import 'package:hive/hive.dart';

import 'hive_adapters.dart';
import 'models/daily_journal_entry.dart';
import 'models/mental_survey_entry.dart';

class StorageService {
  StorageService._();
  static final StorageService instance = StorageService._();

  static const _journalBoxName = 'journal_entries';
  static const _surveyBoxName = 'survey_entries';

  late Box<DailyJournalEntry> _journalBox;
  late Box<MentalSurveyEntry> _surveyBox;

  Future<void> init() async {
    if (!Hive.isAdapterRegistered(1)) {
      Hive.registerAdapter(DailyJournalEntryAdapter());
    }
    if (!Hive.isAdapterRegistered(2)) {
      Hive.registerAdapter(MentalSurveyEntryAdapter());
    }

    _journalBox = await Hive.openBox<DailyJournalEntry>(_journalBoxName);
    _surveyBox = await Hive.openBox<MentalSurveyEntry>(_surveyBoxName);
  }

  DailyJournalEntry? getJournal(String dayKey) => _journalBox.get(dayKey);
  Future<void> putJournal(DailyJournalEntry entry) => _journalBox.put(entry.dayKey, entry);

  MentalSurveyEntry? getSurvey(String dayKey) => _surveyBox.get(dayKey);
  Future<void> putSurvey(MentalSurveyEntry entry) => _surveyBox.put(entry.dayKey, entry);

  List<DailyJournalEntry> getAllJournals() {
    final items = _journalBox.values.toList();
    items.sort((a, b) => a.dayKey.compareTo(b.dayKey));
    return items;
  }

  List<MentalSurveyEntry> getAllSurveys() {
    final items = _surveyBox.values.toList();
    items.sort((a, b) => a.dayKey.compareTo(b.dayKey));
    return items;
  }
}

