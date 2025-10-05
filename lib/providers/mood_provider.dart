import 'package:flutter/material.dart';

enum MoodType {
  happy('😊', 'Happy', Color(0xFFFFF3B0)),
  sad('🥲', 'Sad', Color(0xFFD7E8FF)),
  angry('😡', 'Angry', Color(0xFFFFDADA)),
  tired('😴', 'Tired', Color(0xFFF2E6FF)),
  cool('😎', 'Cool', Color(0xFFE6FFF2)),
  loved('🥰', 'Loved', Color(0xFFFFE0EB)),
  anxious('😬', 'Anxious', Color(0xFFFFF0DA)),
  thoughtful('🤔', 'Thoughtful', Color(0xFFE8F0FF)),
  relaxed('😌', 'Relaxed', Color(0xFFE0FFF1));

  const MoodType(this.emoji, this.label, this.bgColor);
  final String emoji;
  final String label;
  final Color bgColor;
}

class MoodProvider extends ChangeNotifier {
  MoodType _current = MoodType.happy;

  MoodType get currentMood => _current;

  void setMood(MoodType mood) {
    if (_current == mood) return;
    _current = mood;
    notifyListeners();
  }
}
