import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

class GenderScreen extends StatelessWidget {
  const GenderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final selectedGender = ValueNotifier<String?>(null);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: const _GenderAppBar(),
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
              _GenderSelector(selectedGender: selectedGender),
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

class _GenderAppBar extends StatelessWidget implements PreferredSizeWidget {
  const _GenderAppBar();

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      leading: IconButton(
        icon: const Icon(Icons.arrow_back_ios_new, color: Colors.black),
        onPressed: () => Navigator.pop(context),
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
      'Which one are you?',
      textAlign: TextAlign.center,
      style: GoogleFonts.plusJakartaSans(
        fontSize: 24,
        fontWeight: FontWeight.bold,
        color: const Color(0xFF2D3142),
      ),
    );
  }
}

class _GenderSelector extends StatelessWidget {
  final ValueNotifier<String?> selectedGender;

  const _GenderSelector({required this.selectedGender});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<String?>(
      valueListenable: selectedGender,
      builder: (context, value, child) {
        return Row(
          children: [
            Expanded(
              child: _GenderCard(
                label: 'Male',
                imagePath: 'assets/images/male.png',
                isSelected: value == 'Male',
                onTap: () => selectedGender.value = 'Male',
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: _GenderCard(
                label: 'Female',
                imagePath: 'assets/images/female.png',
                isSelected: value == 'Female',
                onTap: () => selectedGender.value = 'Female',
              ),
            ),
          ],
        );
      },
    );
  }
}

class _GenderCard extends StatelessWidget {
  final String label;
  final String imagePath;
  final bool isSelected;
  final VoidCallback onTap;

  const _GenderCard({
    required this.label,
    required this.imagePath,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFF7C69EE).withOpacity(0.6) : Colors.white,
          borderRadius: BorderRadius.circular(24),
          border: isSelected ? null : Border.all(color: const Color(0xFFF1F1F5)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          children: [
            Image.asset(imagePath, height: 160, fit: BoxFit.contain),
            const SizedBox(height: 16),
            Text(
              label,
              style: GoogleFonts.plusJakartaSans(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: isSelected ? Colors.white : const Color(0xFF9C9EB9),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _InfoSection extends StatelessWidget {
  const _InfoSection();

  @override
  Widget build(BuildContext context) {
    return Text(
      'To give you a customize experience\nwe need to know your gender',
      textAlign: TextAlign.center,
      style: GoogleFonts.plusJakartaSans(
        fontSize: 14,
        color: const Color(0xFF9C9EB9),
        height: 1.5,
      ),
    );
  }
}

class _ActionSection extends StatelessWidget {
  const _ActionSection();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          width: double.infinity,
          height: 56,
          child: FilledButton(
            onPressed: () => context.push('/fitness-level'),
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
        ),
        const SizedBox(height: 16),
        TextButton(
          onPressed: () {},
          child: Text(
            'Prefer not to choose',
            style: GoogleFonts.plusJakartaSans(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: const Color(0xFF7C69EE),
            ),
          ),
        ),
      ],
    );
  }
}
