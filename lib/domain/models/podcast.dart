class Podcast {
  final String title;
  final String duration;
  final String imagePath;
  final bool isNew;

  const Podcast({
    required this.title,
    required this.duration,
    required this.imagePath,
    this.isNew = false,
  });
}
