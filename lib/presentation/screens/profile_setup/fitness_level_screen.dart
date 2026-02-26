import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

class FitnessLevelScreen extends StatelessWidget {
  const FitnessLevelScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final pageController = PageController();
    final selectedIndex = ValueNotifier<int>(0);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: const _FitnessLevelAppBar(),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 24.0),
          child: Column(
            children: [
              const _StepIndicator(),
              const SizedBox(height: 8),
              const _HeaderSection(),
              const Spacer(),
              _FitnessLevelCarousel(
                pageController: pageController,
                selectedIndex: selectedIndex,
              ),
              const Spacer(),
              _DotIndicator(pageController: pageController),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}

class _FitnessLevelAppBar extends StatelessWidget implements PreferredSizeWidget {
  const _FitnessLevelAppBar();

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
      "What’s your current\nfitness level?",
      textAlign: TextAlign.center,
      style: GoogleFonts.plusJakartaSans(
        fontSize: 24,
        fontWeight: FontWeight.bold,
        color: const Color(0xFF2D3142),
      ),
    );
  }
}

class _FitnessLevelCarousel extends StatelessWidget {
  final PageController pageController;
  final ValueNotifier<int> selectedIndex;

  const _FitnessLevelCarousel({
    required this.pageController,
    required this.selectedIndex,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 420,
      child: ValueListenableBuilder<int>(
        valueListenable: selectedIndex,
        builder: (context, value, child) {
          return PageView(
            controller: pageController,
            onPageChanged: (index) => selectedIndex.value = index,
            children: [
              _FitnessLevelCard(
                intensity: 2,
                title: 'Moderate Intensity',
                description: 'I always work out regulary two or three times a week.',
                isSelected: value == 0,
                onTap: () => pageController.animateToPage(0, 
                    duration: const Duration(milliseconds: 300), 
                    curve: Curves.easeInOut),
              ),
              _FitnessLevelCard(
                intensity: 1,
                title: 'Beginner',
                description: 'I am new to fitness and want to start slowly.',
                isSelected: value == 1,
                onTap: () => pageController.animateToPage(1, 
                    duration: const Duration(milliseconds: 300), 
                    curve: Curves.easeInOut),
              ),
              _FitnessLevelCard(
                intensity: 3,
                title: 'Advanced',
                description: 'I am a fitness pro and train almost every day.',
                isSelected: value == 2,
                onTap: () => pageController.animateToPage(2, 
                    duration: const Duration(milliseconds: 300), 
                    curve: Curves.easeInOut),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _FitnessLevelCard extends StatelessWidget {
  final int intensity;
  final String title;
  final String description;
  final bool isSelected;
  final VoidCallback onTap;

  const _FitnessLevelCard({
    required this.intensity,
    required this.title,
    required this.description,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 24),
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: isSelected 
              ? const Color(0xFF7C69EE).withOpacity(0.15) 
              : const Color(0xFF7C69EE).withOpacity(0.05),
          borderRadius: BorderRadius.circular(32),
          border: isSelected 
              ? Border.all(color: const Color(0xFF7C69EE), width: 2) 
              : null,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _IntensityIndicator(level: intensity),
            Image.asset('assets/images/fitness_level.png', height: 150),
            Column(
              children: [
                Text(
                  title,
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF2D3142),
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  description,
                  textAlign: TextAlign.center,
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 14,
                    color: const Color(0xFF9C9EB9),
                    height: 1.5,
                  ),
                ),
              ],
            ),
            SizedBox(
              width: double.infinity,
              height: 56,
              child: FilledButton(
                onPressed: () => context.push('/notification'),
                style: FilledButton.styleFrom(
                  backgroundColor: const Color(0xFF7C69EE),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                child: Text(
                  'Select',
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _IntensityIndicator extends StatelessWidget {
  final int level;
  const _IntensityIndicator({required this.level});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: List.generate(3, (index) {
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 2.0),
            child: Icon(
              Icons.local_fire_department,
              size: 20,
              color: index < level
                  ? const Color(0xFF7C69EE)
                  : const Color(0xFFE2E2E9),
            ),
          );
        }),
      ),
    );
  }
}

class _DotIndicator extends StatelessWidget {
  final PageController pageController;
  const _DotIndicator({required this.pageController});

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: pageController,
      builder: (context, child) {
        double page = 0;
        if (pageController.hasClients && pageController.page != null) {
          page = pageController.page!;
        }
        return Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(3, (index) {
            final isSelected = page.round() == index;
            return Container(
              margin: const EdgeInsets.symmetric(horizontal: 4),
              width: isSelected ? 16 : 8,
              height: 8,
              decoration: BoxDecoration(
                color: isSelected ? const Color(0xFF7C69EE) : const Color(0xFFE2E2E9),
                borderRadius: BorderRadius.circular(4),
              ),
            );
          }),
        );
      },
    );
  }
}
