import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../../data/models/journal_entry.dart';

class JournalProvider extends ChangeNotifier {
  Box<JournalEntry>? _box;
  List<JournalEntry> _entries = [];

  List<JournalEntry> get entries => _entries;
  bool get isLoading => _box == null;

  Future<void> init() async {
    if (!Hive.isAdapterRegistered(0)) {
      Hive.registerAdapter(JournalEntryAdapter());
    }
    _box = await Hive.openBox<JournalEntry>('journalBox');
    _loadEntries();
  }

  void _loadEntries() {
    if (_box != null) {
      _entries = _box!.values.toList().cast<JournalEntry>();
      // Sort by newest first
      _entries.sort((a, b) => b.date.compareTo(a.date));
      notifyListeners();
    }
  }

  Future<void> addEntry(JournalEntry entry) async {
    if (_box != null) {
      await _box!.add(entry);
      _loadEntries(); // Refresh list
    }
  }
}
