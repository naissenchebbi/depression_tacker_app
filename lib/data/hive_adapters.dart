import 'package:hive/hive.dart';

import 'models/daily_journal_entry.dart';
import 'models/mental_survey_entry.dart';

class DailyJournalEntryAdapter extends TypeAdapter<DailyJournalEntry> {
  @override
  final int typeId = 1;

  @override
  DailyJournalEntry read(BinaryReader reader) {
    final dayKey = reader.readString();
    final studyHours = reader.readDouble();
    final sleepHours = reader.readDouble();
    final stress = reader.readInt();
    return DailyJournalEntry(
      dayKey: dayKey,
      studyHours: studyHours,
      sleepHours: sleepHours,
      stress: stress,
    );
  }

  @override
  void write(BinaryWriter writer, DailyJournalEntry obj) {
    writer.writeString(obj.dayKey);
    writer.writeDouble(obj.studyHours);
    writer.writeDouble(obj.sleepHours);
    writer.writeInt(obj.stress);
  }
}

class MentalSurveyEntryAdapter extends TypeAdapter<MentalSurveyEntry> {
  @override
  final int typeId = 2;

  @override
  MentalSurveyEntry read(BinaryReader reader) {
    final dayKey = reader.readString();
    final length = reader.readInt();
    final answers = <int>[];
    for (var i = 0; i < length; i++) {
      answers.add(reader.readInt());
    }
    return MentalSurveyEntry(dayKey: dayKey, answers: answers);
  }

  @override
  void write(BinaryWriter writer, MentalSurveyEntry obj) {
    writer.writeString(obj.dayKey);
    writer.writeInt(obj.answers.length);
    for (final a in obj.answers) {
      writer.writeInt(a);
    }
  }
}

