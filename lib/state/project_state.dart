import 'package:flutter/material.dart';

class ProjectState with ChangeNotifier {
  String _projectName = 'Aprender Swift UI';
  int _elapsedMinutes = 45;
  int _totalMinutes = 60;
  bool _isPlaying = true;

  String get projectName => _projectName;
  int get elapsedMinutes => _elapsedMinutes;
  int get totalMinutes => _totalMinutes;
  bool get isPlaying => _isPlaying;
  double get progress => _elapsedMinutes / _totalMinutes;

  void togglePlayPause() {
    _isPlaying = !_isPlaying;
    notifyListeners();
  }
}
