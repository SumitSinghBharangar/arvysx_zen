import 'package:hive/hive.dart';

part 'journal_entry.g.dart'; // This will be generated

@HiveType(typeId: 0)
class JournalEntry extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final DateTime date;

  @HiveField(2)
  final String ambienceTitle;

  @HiveField(3)
  final String mood; 

  @HiveField(4)
  final String text;

  JournalEntry({
    required this.id,
    required this.date,
    required this.ambienceTitle,
    required this.mood,
    required this.text,
  });
}