import 'dart:async';

import 'package:flutter/foundation.dart';

/// Offline-safe voice assistance controller for stepping through safety
/// instructions aloud. Uses a timed speech cadence and exposes live status
/// so the UI can highlight and announce each instruction.
class VoiceAssistantService extends ChangeNotifier {
  Timer? _timer;
  List<String> _script = const [];
  int _currentIndex = -1;
  bool _isSpeaking = false;
  double _rate = 1.0;

  bool get isSpeaking => _isSpeaking;
  int get currentIndex => _currentIndex;
  double get rate => _rate;
  int get totalLines => _script.length;

  String get currentLine =>
      (_currentIndex >= 0 && _currentIndex < _script.length)
          ? _script[_currentIndex]
          : '';

  void setRate(double newRate) {
    _rate = newRate;
    notifyListeners();
    if (_isSpeaking) {
      _scheduleNext();
    }
  }

  void speakScript(List<String> lines) {
    if (lines.isEmpty) return;
    _timer?.cancel();
    _script = lines;
    _currentIndex = 0;
    _isSpeaking = true;
    notifyListeners();
    _scheduleNext();
  }

  void stop() {
    _timer?.cancel();
    _isSpeaking = false;
    _currentIndex = -1;
    notifyListeners();
  }

  void _scheduleNext() {
    _timer?.cancel();
    if (!_isSpeaking || _currentIndex < 0 || _currentIndex >= _script.length) {
      return;
    }
    final words = _script[_currentIndex].split(RegExp(r'\s+')).length;
    final baseMs = (words * 320).clamp(2200, 7000);
    final adjustedMs = (baseMs / _rate).round();

    _timer = Timer(Duration(milliseconds: adjustedMs), () {
      if (!_isSpeaking) return;
      if (_currentIndex + 1 < _script.length) {
        _currentIndex++;
        notifyListeners();
        _scheduleNext();
      } else {
        stop();
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
}
