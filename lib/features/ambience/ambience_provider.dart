import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:flutter/material.dart';
import '../../data/models/ambience_model.dart';

class AmbienceProvider extends ChangeNotifier {
  List<Ambience> _allAmbiences = [];
  List<Ambience> _filteredAmbiences = [];

  bool _isLoading = true;
  String _selectedTag = 'All';
  String _searchQuery = '';

  List<Ambience> get ambiences => _filteredAmbiences;
  bool get isLoading => _isLoading;
  String get selectedTag => _selectedTag;

  // Load data from JSON asset
  Future<void> loadAmbiences() async {
    try {
      final String response = await rootBundle.loadString(
        'assets/data/ambiences.json',
      );
      final List<dynamic> data = json.decode(response);

      _allAmbiences = data.map((json) => Ambience.fromJson(json)).toList();
      _filteredAmbiences = _allAmbiences;

      _isLoading = false;
      notifyListeners();
    } catch (e) {
      debugPrint("Error loading ambiences: $e");
      _isLoading = false;
      notifyListeners();
    }
  }

  // Filter logic for Search + Tags
  void filter(String query, String tag) {
    _searchQuery = query;
    _selectedTag = tag;

    _filteredAmbiences = _allAmbiences.where((ambience) {
      final matchesTag = tag == 'All' || ambience.tag == tag;
      final matchesSearch = ambience.title.toLowerCase().contains(
        query.toLowerCase(),
      );
      return matchesTag && matchesSearch;
    }).toList();

    notifyListeners();
  }

  void clearFilters() {
    _searchQuery = '';
    _selectedTag = 'All';
    _filteredAmbiences = _allAmbiences;
    notifyListeners();
  }
}
