import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

class WeightScreen extends StatelessWidget {
  const WeightScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final weightUnit = ValueNotifier<String>('lbs');
    final weightValue = ValueNotifier<int>(120);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: const _WeightAppBar(),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            children: [
              const SizedBox(height: 24),
              Image.asset(
                'assets/images/weight.png',
                height: 180,
                fit: BoxFit.contain,
              ),
              const SizedBox(height: 24),
              const _StepIndicator(),
              const SizedBox(height: 8),
              const _HeaderSection(),
              const SizedBox(height: 32),
              _UnitToggle(unit: weightUnit),
              const Spacer(),
              _WeightDisplay(value: weightValue, unit: weightUnit),
              const SizedBox(height: 24),
              _WeightRuler(value: weightValue),
              const Spacer(),
              const _ActionSection(),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}

class _WeightAppBar extends StatelessWidget implements PreferredSizeWidget {
  const _WeightAppBar();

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
          onPressed: () => context.push('/ready-to-go'),
          child: Text(
            'Next',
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
      'What is your weight?',
      textAlign: TextAlign.center,
      style: GoogleFonts.plusJakartaSans(
        fontSize: 24,
        fontWeight: FontWeight.bold,
        color: const Color(0xFF2D3142),
      ),
    );
  }
}

class _UnitToggle extends StatelessWidget {
  final ValueNotifier<String> unit;
  const _UnitToggle({required this.unit});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<String>(
      valueListenable: unit,
      builder: (context, value, child) {
        return Container(
          height: 56,
          padding: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            color: const Color(0xFFF8F8FA),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Row(
            children: [
              _ToggleItem(
                label: 'lbs',
                isSelected: value == 'lbs',
                onTap: () => unit.value = 'lbs',
              ),
              _ToggleItem(
                label: 'kg',
                isSelected: value == 'kg',
                onTap: () => unit.value = 'kg',
              ),
            ],
          ),
        );
      },
    );
  }
}

class _ToggleItem extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _ToggleItem({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: isSelected ? const Color(0xFF7C69EE).withOpacity(0.6) : Colors.transparent,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(
            label,
            style: GoogleFonts.plusJakartaSans(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: isSelected ? Colors.white : const Color(0xFF9C9EB9),
            ),
          ),
        ),
      ),
    );
  }
}

class _WeightDisplay extends StatelessWidget {
  final ValueNotifier<int> value;
  final ValueNotifier<String> unit;

  const _WeightDisplay({required this.value, required this.unit});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<int>(
      valueListenable: value,
      builder: (context, weight, child) {
        return ValueListenableBuilder<String>(
          valueListenable: unit,
          builder: (context, currentUnit, child) {
            return Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.baseline,
              textBaseline: TextBaseline.alphabetic,
              children: [
                Text(
                  '$weight',
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 64,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF2D3142),
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  currentUnit,
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: const Color(0xFF2D3142),
                  ),
                ),
              ],
            );
          },
        );
      },
    );
  }
}

class _WeightRuler extends StatelessWidget {
  final ValueNotifier<int> value;
  const _WeightRuler({required this.value});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 100,
      child: Stack(
        alignment: Alignment.center,
        children: [
          NotificationListener<ScrollNotification>(
            onNotification: (notification) {
              if (notification is ScrollUpdateNotification) {
                // Approximate weight mapping based on scroll position
                final newValue = 70 + (notification.metrics.pixels / 10).round();
                if (newValue != value.value) {
                  value.value = newValue.clamp(30, 300);
                }
              }
              return true;
            },
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              physics: const BouncingScrollPhysics(),
              itemBuilder: (context, index) {
                final isMajor = index % 10 == 0;
                return Container(
                  width: 10,
                  alignment: Alignment.topCenter,
                  child: Column(
                    children: [
                      Container(
                        width: 2,
                        height: isMajor ? 40 : 20,
                        color: const Color(0xFF7C69EE).withOpacity(isMajor ? 0.8 : 0.3),
                      ),
                      if (isMajor)
                        Padding(
                          padding: const EdgeInsets.only(top: 8.0),
                          child: Text(
                            '${index + 70}',
                            style: GoogleFonts.plusJakartaSans(
                              fontSize: 12,
                              color: const Color(0xFF9C9EB9),
                            ),
                          ),
                        ),
                    ],
                  ),
                );
              },
            ),
          ),
          Positioned(
            bottom: 0,
            child: Column(
              children: [
                Container(
                  width: 2,
                  height: 60,
                  color: const Color(0xFF7C69EE),
                ),
                const Icon(
                  Icons.arrow_drop_up,
                  color: Color(0xFF7C69EE),
                  size: 24,
                ),
              ],
            ),
          ),
        ],
      ),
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
        onPressed: () => context.push('/ready-to-go'),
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
