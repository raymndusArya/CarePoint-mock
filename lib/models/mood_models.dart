import 'package:flutter/material.dart';

// Model for a single mood option
class MoodOption {
  final IconData icon;
  final Color color;

  const MoodOption(this.icon, this.color);
}

// Data for the mood options
const List<MoodOption> moodOptions = [
  MoodOption(Icons.sentiment_very_satisfied, Color(0xFF2D5465)),
  MoodOption(Icons.sentiment_satisfied, Color(0xFF4A6659)),
  MoodOption(Icons.sentiment_dissatisfied, Color(0xFF444444)),
  MoodOption(Icons.sentiment_very_dissatisfied, Color(0xFFC62828)),
];