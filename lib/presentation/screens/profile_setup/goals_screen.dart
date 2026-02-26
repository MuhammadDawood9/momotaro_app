import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../data/repositories/goal_repository.dart';
import '../../../domain/models/goal.dart';

class GoalsScreen extends StatelessWidget {
  const GoalsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final selectedGoals = ValueNotifier<List<String>>([]);
    final repository = GoalRepository();

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: const _GoalsAppBar(),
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
                child: FutureBuilder<List<Goal>>(
                  future: repository.getGoals(),
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return const Center(child: CircularProgressIndicator());
                    }
                    if (!snapshot.hasData) return const SizedBox();
                    return _GoalsList(
                      goals: snapshot.data!,
                      selectedGoals: selectedGoals,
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

class _GoalsAppBar extends StatelessWidget implements PreferredSizeWidget {
  const _GoalsAppBar();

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
    return Column(
      children: [
        Text(
          'Let us know how we\ncan help you',
          textAlign: TextAlign.center,
          style: GoogleFonts.plusJakartaSans(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: const Color(0xFF2D3142),
          ),
        ),
        const SizedBox(height: 12),
        Text(
          'You always can change this later',
          textAlign: TextAlign.center,
          style: GoogleFonts.plusJakartaSans(
            fontSize: 16,
            color: const Color(0xFF9C9EB9),
          ),
        ),
      ],
    );
  }
}

class _GoalsList extends StatelessWidget {
  final List<Goal> goals;
  final ValueNotifier<List<String>> selectedGoals;

  const _GoalsList({
    required this.goals,
    required this.selectedGoals,
  });

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<List<String>>(
      valueListenable: selectedGoals,
      builder: (context, selected, child) {
        return ListView.separated(
          itemCount: goals.length,
          separatorBuilder: (_, __) => const SizedBox(height: 16),
          itemBuilder: (context, index) {
            final goal = goals[index];
            final isSelected = selected.contains(goal.label);
            return _GoalItem(
              goal: goal,
              isSelected: isSelected,
              onTap: () {
                final current = List<String>.from(selectedGoals.value);
                if (isSelected) {
                  current.remove(goal.label);
                } else {
                  current.add(goal.label);
                }
                selectedGoals.value = current;
              },
            );
          },
        );
      },
    );
  }
}

class _GoalItem extends StatelessWidget {
  final Goal goal;
  final bool isSelected;
  final VoidCallback onTap;

  const _GoalItem({
    required this.goal,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: isSelected ? goal.activeColor : Colors.white,
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            Text(
              goal.emoji,
              style: const TextStyle(fontSize: 24),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Text(
                goal.label,
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: isSelected ? Colors.white : const Color(0xFF2D3142),
                ),
              ),
            ),
            _CustomCheckbox(isSelected: isSelected),
          ],
        ),
      ),
    );
  }
}

class _CustomCheckbox extends StatelessWidget {
  final bool isSelected;

  const _CustomCheckbox({required this.isSelected});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 24,
      height: 24,
      decoration: BoxDecoration(
        color: isSelected ? Colors.white : const Color(0xFFE2E2E9),
        borderRadius: BorderRadius.circular(8),
      ),
      child: isSelected
          ? const Icon(
              Icons.check,
              size: 16,
              color: Color(0xFF7C69EE),
            )
          : null,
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
        onPressed: () => context.push('/gender'),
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
