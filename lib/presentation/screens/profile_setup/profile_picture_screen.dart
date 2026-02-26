import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

class ProfilePictureScreen extends StatelessWidget {
  const ProfilePictureScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final selectedIndex = ValueNotifier<int>(2);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: const _ProfileAppBar(),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            children: [
              const SizedBox(height: 40),
              const _StepIndicator(),
              const SizedBox(height: 8),
              const _HeaderSection(),
              const Spacer(),
              _AvatarSelector(selectedIndex: selectedIndex),
              const Spacer(),
              const _InfoSection(),
              const SizedBox(height: 40),
              const _ActionSection(),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}

class _ProfileAppBar extends StatelessWidget implements PreferredSizeWidget {
  const _ProfileAppBar();

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      leading: IconButton(
        icon: const Icon(Icons.arrow_back_ios_new, color: Colors.black),
        onPressed: () => context.pop(),
      ),
      title: ClipRRect(
        borderRadius: BorderRadius.circular(8),
        child: const LinearProgressIndicator(
          value: 1 / 7,
          minHeight: 8,
          backgroundColor: Color(0xFFF1F1F5),
          valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF7C69EE)),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => context.push('/interests'),
          child: Text(
            'Skip',
            style: GoogleFonts.plusJakartaSans(
              color: const Color(0xFF7C69EE),
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        const SizedBox(width: 8),
      ],
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(1),
        child: Container(
          color: const Color(0xFF7C69EE).withOpacity(0.1),
          height: 1,
        ),
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight + 1);
}

class _StepIndicator extends StatelessWidget {
  const _StepIndicator();

  @override
  Widget build(BuildContext context) {
    return Text(
      'STEP 1/7',
      style: GoogleFonts.plusJakartaSans(
        fontSize: 12,
        fontWeight: FontWeight.bold,
        color: const Color(0xFF7C69EE),
        letterSpacing: 1.2,
      ),
    );
  }
}

class _HeaderSection extends StatelessWidget {
  const _HeaderSection();

  @override
  Widget build(BuildContext context) {
    return Text(
      'Profile Picture',
      style: GoogleFonts.plusJakartaSans(
        fontSize: 24,
        fontWeight: FontWeight.bold,
        color: const Color(0xFF2D3142),
      ),
    );
  }
}

class _AvatarSelector extends StatelessWidget {
  final ValueNotifier<int> selectedIndex;
  final List<String> emojis = const ['🐶', '🐵', '👻', '😺', '🐰'];

  const _AvatarSelector({required this.selectedIndex});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: selectedIndex,
      builder: (context, value, child) {
        return Column(
          children: [
            const Icon(Icons.arrow_drop_down, color: Color(0xFF7C69EE)),
            const SizedBox(height: 16),
            SizedBox(
              height: 120,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                shrinkWrap: true,
                itemCount: emojis.length,
                separatorBuilder: (_, __) => const SizedBox(width: 16),
                itemBuilder: (context, index) {
                  final isSelected = value == index;
                  return GestureDetector(
                    onTap: () => selectedIndex.value = index,
                    child: _AvatarItem(
                      emoji: emojis[index],
                      isSelected: isSelected,
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 16),
            const Icon(Icons.arrow_drop_up, color: Color(0xFF7C69EE)),
          ],
        );
      },
    );
  }
}

class _AvatarItem extends StatelessWidget {
  final String emoji;
  final bool isSelected;

  const _AvatarItem({required this.emoji, required this.isSelected});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 80,
      height: 80,
      decoration: BoxDecoration(
        color: isSelected ? const Color(0xFF7C69EE).withOpacity(0.4) 
            : Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      alignment: Alignment.center,
      child: Text(
        emoji,
        style: const TextStyle(fontSize: 40),
      ),
    );
  }
}

class _InfoSection extends StatelessWidget {
  const _InfoSection();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          'You can select photo from one of\nthis emoji or add your own photo\nas profile picture',
          textAlign: TextAlign.center,
          style: GoogleFonts.plusJakartaSans(
            fontSize: 16,
            color: const Color(0xFF9C9EB9),
            height: 1.5,
          ),
        ),
        const SizedBox(height: 24),
        TextButton(
          onPressed: () {},
          child: Text(
            'Add Custom Photo',
            style: GoogleFonts.plusJakartaSans(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: const Color(0xFF7C69EE),
            ),
          ),
        ),
      ],
    );
  }
}

class _ActionSection extends StatelessWidget {
  const _ActionSection();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 56,
      child: FilledButton(
        onPressed: () => context.push('/interests'),
        style: FilledButton.styleFrom(
          backgroundColor: const Color(0xFF7C69EE),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
        child: Text(
          'Continue',
          style: GoogleFonts.plusJakartaSans(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}
