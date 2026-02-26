import '../../domain/models/interest.dart';

class InterestRepository {
  Future<List<Interest>> getInterests() async {
    await Future.delayed(const Duration(milliseconds: 500));
    return [
      const Interest(label: 'Nutrition', emoji: '🍉'),
      const Interest(label: 'Organic', emoji: '🌾'),
      const Interest(label: 'Meditation', emoji: '🌿'),
      const Interest(label: 'Sports', emoji: '🏂'),
      const Interest(label: 'Smoke Free', emoji: '🚬'),
      const Interest(label: 'Sleep', emoji: '🛌'),
      const Interest(label: 'Health', emoji: '💪'),
      const Interest(label: 'Running', emoji: '👟'),
      const Interest(label: 'Vegan', emoji: '🥑'),
    ];
  }
}
