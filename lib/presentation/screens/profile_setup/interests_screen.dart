import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../data/repositories/interest_repository.dart';
import '../../../domain/models/interest.dart';

class InterestsScreen extends StatelessWidget {
  const InterestsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final selectedInterests = ValueNotifier<List<String>>([]);
    final repository = InterestRepository();

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: const _InterestsAppBar(),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            children: [
              const SizedBox(height: 40),
              const _StepIndicator(),
              const SizedBox(height: 8),
              const _HeaderSection(),
              const SizedBox(height: 32),
              Expanded(
                child: FutureBuilder<List<Interest>>(
                  future: repository.getInterests(),
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return const Center(child: CircularProgressIndicator());
                    }
                    if (!snapshot.hasData) return const SizedBox();
                    return _InterestsGrid(
                      interests: snapshot.data!,
                      selectedInterests: selectedInterests,
                    );
                  },
                ),
              ),
              const _ActionSection(),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}

class _InterestsAppBar extends StatelessWidget implements PreferredSizeWidget {
  const _InterestsAppBar();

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
          onPressed: () => context.push('/goals'),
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
      'Time to customize\nyour interest',
      textAlign: TextAlign.center,
      style: GoogleFonts.plusJakartaSans(
        fontSize: 24,
        fontWeight: FontWeight.bold,
        color: const Color(0xFF2D3142),
      ),
    );
  }
}

class _InterestsGrid extends StatelessWidget {
  final List<Interest> interests;
  final ValueNotifier<List<String>> selectedInterests;

  const _InterestsGrid({
    required this.interests,
    required this.selectedInterests,
  });

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<List<String>>(
      valueListenable: selectedInterests,
      builder: (context, selected, child) {
        return GridView.builder(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            mainAxisSpacing: 20,
            crossAxisSpacing: 20,
            childAspectRatio: 0.85,
          ),
          itemCount: interests.length,
          itemBuilder: (context, index) {
            final interest = interests[index];
            final isSelected = selected.contains(interest.label);
            return _InterestItem(
              interest: interest,
              isSelected: isSelected,
              onTap: () {
                final current = List<String>.from(selectedInterests.value);
                if (isSelected) {
                  current.remove(interest.label);
                } else {
                  current.add(interest.label);
                }
                selectedInterests.value = current;
              },
            );
          },
        );
      },
    );
  }
}

class _InterestItem extends StatelessWidget {
  final Interest interest;
  final bool isSelected;
  final VoidCallback onTap;

  const _InterestItem({
    required this.interest,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                color: isSelected 
                    ? _getThemeColor(interest.label) 
                    : Colors.white,
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(
                    color: isSelected 
                        ? _getThemeColor(interest.label).withOpacity(0.3)
                        : Colors.black.withOpacity(0.05),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              alignment: Alignment.center,
              child: Text(
                interest.emoji,
                style: const TextStyle(fontSize: 32),
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            interest.label,
            style: GoogleFonts.plusJakartaSans(
              fontSize: 14,
              fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
              color: const Color(0xFF2D3142),
            ),
          ),
        ],
      ),
    );
  }

  Color _getThemeColor(String label) {
    switch (label) {
      case 'Sports':
        return const Color(0xFFFF9E9E);
      case 'Running':
        return const Color(0xFFB4A6FF);
      case 'Vegan':
        return const Color(0xFF78E3D8);
      default:
        return const Color(0xFF7C69EE).withOpacity(0.4);
    }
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
        onPressed: () => context.push('/goals'),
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
