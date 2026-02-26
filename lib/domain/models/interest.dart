import 'package:flutter/material.dart';

class Interest {
  final String label;
  final String emoji;
  final Color? color;

  const Interest({
    required this.label,
    required this.emoji,
    this.color,
  });
}
