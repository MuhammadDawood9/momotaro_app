import 'package:flutter/material.dart';

class Goal {
  final String label;
  final String emoji;
  final Color activeColor;

  const Goal({
    required this.label,
    required this.emoji,
    required this.activeColor,
  });
}
