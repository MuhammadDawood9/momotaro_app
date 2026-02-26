import '../../domain/models/goal.dart';
import 'package:flutter/material.dart';

class GoalRepository {
  Future<List<Goal>> getGoals() async {
    await Future.delayed(const Duration(milliseconds: 500));
    return const [
      Goal(
        label: 'Weight loss',
        emoji: '🍉',
        activeColor: Color(0xFFFFA08A),
      ),
      Goal(
        label: 'Better sleeping habit',
        emoji: '🛌',
        activeColor: Color(0xFF4A5578),
      ),
      Goal(
        label: 'Track my nutrition',
        emoji: '🥑',
        activeColor: Color(0xFF78E3D8),
      ),
      Goal(
        label: 'Improve overall fitness',
        emoji: '💪',
        activeColor: Color(0xFFFFCC80),
      ),
    ];
  }
}
