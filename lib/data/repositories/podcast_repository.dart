import '../../domain/models/podcast.dart';

class PodcastRepository {
  Future<List<Podcast>> getWellnessPodcasts() async {
    await Future.delayed(const Duration(milliseconds: 500));
    return const [
      Podcast(
        title: 'Living Beyond Fear',
        duration: '15 minutes',
        imagePath: 'assets/images/2.png',
        isNew: true,
      ),
      Podcast(
        title: 'The Twilight Zone',
        duration: '15 minutes',
        imagePath: 'assets/images/3.png',
      ),
      Podcast(
        title: 'Retrain Your Brain',
        duration: '15 minutes',
        imagePath: 'assets/images/4.png',
        isNew: true,
      ),
      Podcast(
        title: 'A Meditation Lullaby',
        duration: '15 minutes',
        imagePath: 'assets/images/5.png',
      ),
    ];
  }
}
