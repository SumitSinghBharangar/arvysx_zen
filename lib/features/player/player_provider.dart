import 'dart:async';
import 'package:flutter/material.dart';
import 'package:just_audio/just_audio.dart';
import '../../data/models/ambience_model.dart';

class PlayerProvider extends ChangeNotifier {
  final AudioPlayer _audioPlayer = AudioPlayer();

  Ambience? _currentAmbience;
  bool _isPlaying = false;
  bool _isSessionActive = false; // Controls Mini-player visibility

  // Timer logic
  Timer? _sessionTimer;
  int _elapsedSeconds = 0;
  int _totalSeconds = 0;

  // Getters
  Ambience? get currentAmbience => _currentAmbience;
  bool get isPlaying => _isPlaying;
  bool get isSessionActive => _isSessionActive;
  double get progress =>
      _totalSeconds == 0 ? 0 : _elapsedSeconds / _totalSeconds;
  String get timeDisplay => _formatTime(_elapsedSeconds);

  // Initialize and Start Session
  Future<void> startSession(Ambience ambience) async {
    _currentAmbience = ambience;
    _totalSeconds = ambience.durationSec;
    _elapsedSeconds = 0;
    _isSessionActive = true;

    try {
      // Load audio from asset
      await _audioPlayer.setAsset(ambience.audioAsset);
      await _audioPlayer.setLoopMode(
        LoopMode.one,
      ); // Loop indefinitely [cite: 77]
      play();
    } catch (e) {
      debugPrint("Error loading audio: $e");
    }
    notifyListeners();
  }

  void play() {
    _audioPlayer.play();
    _isPlaying = true;
    _startTimer();
    notifyListeners();
  }

  void pause() {
    _audioPlayer.pause();
    _isPlaying = false;
    _sessionTimer?.cancel();
    notifyListeners();
  }

  void endSession() {
    _stopInternal();
    _isSessionActive = false; // Hides mini-player
    notifyListeners();
  }

  // Internal helper to stop audio/timer without hiding mini-player immediately
  void _stopInternal() {
    _audioPlayer.stop();
    _sessionTimer?.cancel();
    _isPlaying = false;
  }

  void _startTimer() {
    _sessionTimer?.cancel();
    _sessionTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_elapsedSeconds < _totalSeconds) {
        _elapsedSeconds++;
        notifyListeners();
      } else {
        // Session Complete
        pause();
        // Trigger completion logic (Navigate to Journal)
        // We will handle navigation in the UI layer listening to this state
      }
    });
  }

  String _formatTime(int seconds) {
    final minutes = (seconds ~/ 60).toString().padLeft(2, '0');
    final secs = (seconds % 60).toString().padLeft(2, '0');
    return "$minutes:$secs";
  }

  @override
  void dispose() {
    _audioPlayer.dispose();
    _sessionTimer?.cancel();
    super.dispose();
  }
}
