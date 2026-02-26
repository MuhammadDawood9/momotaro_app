import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:go_router/go_router.dart';

class PodcastDetailsScreen extends StatelessWidget {
  const PodcastDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: const _DetailsAppBar(),
      body: const SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.0),
              child: _HeaderSection(),
            ),
            SizedBox(height: 24),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.0),
              child: _FeaturedImage(),
            ),
            SizedBox(height: 24),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.0),
              child: _DescriptionSection(),
            ),
            SizedBox(height: 24),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.0),
              child: _OfflineDownloadToggle(),
            ),
            SizedBox(height: 32),
            _SessionsSection(),
            SizedBox(height: 32),
            _RateAndReviewSection(),
            SizedBox(height: 32),
            _ReviewsList(),
            SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}

class _DetailsAppBar extends StatelessWidget implements PreferredSizeWidget {
  const _DetailsAppBar();

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      leading: IconButton(
        icon: const Icon(Icons.arrow_back_ios_new, color: Colors.black),
        onPressed: () => context.pop(),
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}

class _HeaderSection extends StatelessWidget {
  const _HeaderSection();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'WELLNESS',
          style: GoogleFonts.plusJakartaSans(
            fontSize: 12,
            fontWeight: FontWeight.bold,
            color: const Color(0xFF7C69EE),
            letterSpacing: 1.2,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'Sleep With Me\nBedtime Stories',
          style: GoogleFonts.plusJakartaSans(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: const Color(0xFF2D3142),
          ),
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            const CircleAvatar(
              radius: 20,
              backgroundImage: AssetImage('assets/images/Avatar.png'),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                'by Joseph Fink',
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 14,
                  color: const Color(0xFF2D3142),
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF7C69EE).withOpacity(0.1),
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: Text(
                'Follow',
                style: GoogleFonts.plusJakartaSans(
                  color: const Color(0xFF7C69EE),
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _FeaturedImage extends StatelessWidget {
  const _FeaturedImage();

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(32),
      child: Image.asset(
        'assets/images/sleep.png',
        width: double.infinity,
        fit: BoxFit.cover,
      ),
    );
  }
}

class _DescriptionSection extends StatelessWidget {
  const _DescriptionSection();

  @override
  Widget build(BuildContext context) {
    return Text(
      'Train your mind for a happier, healthier life by learning the fundamentals of mediation and mindfulness.',
      style: GoogleFonts.plusJakartaSans(
        fontSize: 16,
        color: const Color(0xFF9C9EB9),
        height: 1.6,
      ),
    );
  }
}

class _OfflineDownloadToggle extends StatelessWidget {
  const _OfflineDownloadToggle();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFFF8F8FA),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Offline download',
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF2D3142),
                  ),
                ),
                Text(
                  '100 mb',
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 12,
                    color: const Color(0xFF9C9EB9),
                  ),
                ),
              ],
            ),
          ),
          Switch(
            value: true,
            onChanged: (val) {},
            activeColor: const Color(0xFF7C69EE),
          ),
        ],
      ),
    );
  }
}

class _SessionsSection extends StatelessWidget {
  const _SessionsSection();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '4 Sessions',
            style: GoogleFonts.plusJakartaSans(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: const Color(0xFF2D3142),
            ),
          ),
          const SizedBox(height: 16),
          const _SessionItem(
            title: 'Train Whistle At Night',
            subtitle: '15 mins - Free',
            isLocked: false,
          ),
          const _SessionItem(
            title: 'The Twilight Zone',
            subtitle: '30 mins - Free',
            isLocked: false,
          ),
          const _SessionItem(
            title: 'Train Whistle At Night',
            subtitle: 'Locked',
            isLocked: true,
          ),
          const _SessionItem(
            title: 'The Twilight Zone',
            subtitle: 'Locked',
            isLocked: true,
          ),
        ],
      ),
    );
  }
}

class _SessionItem extends StatelessWidget {
  final String title;
  final String subtitle;
  final bool isLocked;

  const _SessionItem({
    required this.title,
    required this.subtitle,
    required this.isLocked,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: isLocked ? const Color(0xFFF1F1F5) : const Color(0xFF7C69EE).withOpacity(0.1),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(
              isLocked ? Icons.lock : Icons.play_arrow,
              color: isLocked ? const Color(0xFF9C9EB9) : const Color(0xFF7C69EE),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF2D3142),
                  ),
                ),
                Text(
                  subtitle,
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 12,
                    color: const Color(0xFF9C9EB9),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _RateAndReviewSection extends StatelessWidget {
  const _RateAndReviewSection();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 32, horizontal: 24),
      decoration: BoxDecoration(
        color: const Color(0xFF7C69EE).withOpacity(0.1),
      ),
      child: Column(
        children: [
          Text(
            'Rate & review',
            style: GoogleFonts.plusJakartaSans(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: const Color(0xFF2D3142),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Share your experience to help others',
            style: GoogleFonts.plusJakartaSans(
              fontSize: 14,
              color: const Color(0xFF9C9EB9),
            ),
          ),
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(5, (index) {
              return Icon(
                index < 3 ? Icons.star : Icons.star_border,
                color: const Color(0xFF7C69EE),
                size: 32,
              );
            }),
          ),
        ],
      ),
    );
  }
}

class _ReviewsList extends StatelessWidget {
  const _ReviewsList();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                '4.7',
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFF2D3142),
                ),
              ),
              const SizedBox(width: 8),
              const Icon(Icons.star, color: Color(0xFF7C69EE), size: 24),
              const SizedBox(width: 8),
              Text(
                '(28 Reviews)',
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 14,
                  color: const Color(0xFF9C9EB9),
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          const _ReviewItem(
            name: 'Marie Smith',
            time: '1 mo ago',
            rating: 5.0,
            comment: '👍 I try other meditation podcasts and always come back to this. Beautifully arranged and spoken. It got me there.',
            avatar: 'assets/images/girl.png',
          ),
          const SizedBox(height: 24),
          const _ReviewItem(
            name: 'Jack Snow',
            time: '1 mo ago',
            rating: 5.0,
            comment: 'I use this most every morning to get me moving with whatever may be on my mind that needs attention',
            avatar: 'assets/images/boy.png',
          ),
        ],
      ),
    );
  }
}

class _ReviewItem extends StatelessWidget {
  final String name;
  final String time;
  final double rating;
  final String comment;
  final String avatar;

  const _ReviewItem({
    required this.name,
    required this.time,
    required this.rating,
    required this.comment,
    required this.avatar,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            CircleAvatar(
              radius: 20,
              backgroundImage: AssetImage(avatar),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: const Color(0xFF2D3142),
                    ),
                  ),
                  Text(
                    time,
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 12,
                      color: const Color(0xFF9C9EB9),
                    ),
                  ),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: const Color(0xFF7C69EE).withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                children: [
                  const Icon(Icons.star, color: Color(0xFF7C69EE), size: 12),
                  const SizedBox(width: 4),
                  Text(
                    rating.toString(),
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: const Color(0xFF7C69EE),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Text(
          comment,
          style: GoogleFonts.plusJakartaSans(
            fontSize: 14,
            color: const Color(0xFF9C9EB9),
            height: 1.5,
          ),
        ),
      ],
    );
  }
}
