import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

class SetPasswordScreen extends StatelessWidget {
  const SetPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final passwordNotifier = ValueNotifier<String>('');
    final isVisible = ValueNotifier<bool>(false);
    final isShift = ValueNotifier<bool>(false);
    final isNumeric = ValueNotifier<bool>(false);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: const _AuthAppBar(),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 24.0),
                child: Column(
                  children: [
                    const SizedBox(height: 40),
                    const _StepIndicator(),
                    const SizedBox(height: 8),
                    const _HeaderSection(),
                    const SizedBox(height: 48),
                    _PasswordDisplay(
                      password: passwordNotifier,
                      isVisible: isVisible,
                    ),
                    const SizedBox(height: 16),
                    const _StrengthIndicator(),
                    const SizedBox(height: 24),
                    const _RequirementsSection(),
                    const SizedBox(height: 48),
                    const _ActionSection(),
                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ),
            _AlphanumericKeyboard(
              password: passwordNotifier,
              isShift: isShift,
              isNumeric: isNumeric,
            ),
          ],
        ),
      ),
    );
  }
}

class _AuthAppBar extends StatelessWidget implements PreferredSizeWidget {
  const _AuthAppBar();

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
      'Set your password',
      textAlign: TextAlign.center,
      style: GoogleFonts.plusJakartaSans(
        fontSize: 24,
        fontWeight: FontWeight.bold,
        color: const Color(0xFF2D3142),
      ),
    );
  }
}

class _PasswordDisplay extends StatelessWidget {
  final ValueNotifier<String> password;
  final ValueNotifier<bool> isVisible;

  const _PasswordDisplay({
    required this.password,
    required this.isVisible,
  });

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<bool>(
      valueListenable: isVisible,
      builder: (context, visible, child) {
        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 20,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: Row(
            children: [
              Expanded(
                child: ValueListenableBuilder<String>(
                  valueListenable: password,
                  builder: (context, value, child) {
                    final displayValue = visible ? value : '•' * value.length;
                    return Text(
                      displayValue.isEmpty ? '••••••' : displayValue,
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 24,
                        fontWeight: FontWeight.w600,
                        color: value.isEmpty
                            ? const Color(0xFF9C9EB9).withOpacity(0.3)
                            : const Color(0xFF2D3142),
                        letterSpacing: visible ? 0 : 4,
                      ),
                    );
                  },
                ),
              ),
              IconButton(
                icon: Icon(
                  visible ? Icons.visibility : Icons.visibility_off,
                  color: const Color(0xFF9C9EB9),
                ),
                onPressed: () => isVisible.value = !visible,
              ),
            ],
          ),
        );
      },
    );
  }
}

class _StrengthIndicator extends StatelessWidget {
  const _StrengthIndicator();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: List.generate(4, (index) {
        final isActive = index < 3;
        return Expanded(
          child: Container(
            height: 4,
            margin: EdgeInsets.only(
              right: index == 3 ? 0 : 8,
            ),
            decoration: BoxDecoration(
              color: isActive ? const Color(0xFFB4A6FF) : const Color(0xFFF1F1F5),
              borderRadius: BorderRadius.circular(2),
            ),
          ),
        );
      }),
    );
  }
}

class _RequirementsSection extends StatelessWidget {
  const _RequirementsSection();

  @override
  Widget build(BuildContext context) {
    return const Column(
      children: [
        Row(
          children: [
            Expanded(child: _RequirementItem(label: '8+ characters')),
            Expanded(child: _RequirementItem(label: '1 uppercase')),
          ],
        ),
        SizedBox(height: 12),
        Row(
          children: [
            Expanded(child: _RequirementItem(label: '1 symbols')),
            Expanded(child: _RequirementItem(label: '1 number')),
          ],
        ),
      ],
    );
  }
}

class _RequirementItem extends StatelessWidget {
  final String label;

  const _RequirementItem({required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 4,
          height: 4,
          decoration: const BoxDecoration(
            color: Color(0xFF9C9EB9),
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(width: 8),
        Text(
          label,
          style: GoogleFonts.plusJakartaSans(
            fontSize: 14,
            color: const Color(0xFF9C9EB9),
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
        onPressed: () => context.push('/fingerprint'),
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

class _AlphanumericKeyboard extends StatelessWidget {
  final ValueNotifier<String> password;
  final ValueNotifier<bool> isShift;
  final ValueNotifier<bool> isNumeric;

  const _AlphanumericKeyboard({
    required this.password,
    required this.isShift,
    required this.isNumeric,
  });

  static const _keysAlpha = [
    ['q', 'w', 'e', 'r', 't', 'y', 'u', 'i', 'o', 'p'],
    ['a', 's', 'd', 'f', 'g', 'h', 'j', 'k', 'l'],
    ['Shift', 'z', 'x', 'c', 'v', 'b', 'n', 'm', 'Delete'],
    ['123', 'Space', 'Return'],
  ];

  static const _keysNumeric = [
    ['1', '2', '3', '4', '5', '6', '7', '8', '9', '0'],
    ['@', '#', '_', '&', '-', '+', '(', ')', '/'],
    ['ABC', '.', ',', '?', '!', 'Delete'],
    ['Space', 'Return'],
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFFF8F8FA),
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: ValueListenableBuilder<bool>(
        valueListenable: isNumeric,
        builder: (context, numeric, child) {
          final keys = numeric ? _keysNumeric : _keysAlpha;
          return Column(
            children: keys
                .map((row) => _KeyboardRow(
                      keys: row,
                      password: password,
                      isShift: isShift,
                      isNumeric: isNumeric,
                    ))
                .toList(),
          );
        },
      ),
    );
  }
}

class _KeyboardRow extends StatelessWidget {
  final List<String> keys;
  final ValueNotifier<String> password;
  final ValueNotifier<bool> isShift;
  final ValueNotifier<bool> isNumeric;

  const _KeyboardRow({
    required this.keys,
    required this.password,
    required this.isShift,
    required this.isNumeric,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 2),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: keys.map((key) {
          return Expanded(
            flex: (key == 'Space' || key == 'Return') ? 4 : (key == 'Shift' || key == 'Delete' || key == '123' || key == 'ABC') ? 2 : 1,
            child: _KeyboardKey(
              label: key,
              password: password,
              isShift: isShift,
              isNumeric: isNumeric,
            ),
          );
        }).toList(),
      ),
    );
  }
}

class _KeyboardKey extends StatelessWidget {
  final String label;
  final ValueNotifier<String> password;
  final ValueNotifier<bool> isShift;
  final ValueNotifier<bool> isNumeric;

  const _KeyboardKey({
    required this.label,
    required this.password,
    required this.isShift,
    required this.isNumeric,
  });

  void _onKeyPress() {
    if (label == 'Delete') {
      if (password.value.isNotEmpty) {
        password.value = password.value.substring(0, password.value.length - 1);
      }
    } else if (label == 'Space') {
      password.value += ' ';
    } else if (label == 'Shift') {
      isShift.value = !isShift.value;
    } else if (label == '123' || label == 'ABC') {
      isNumeric.value = !isNumeric.value;
    } else if (label == 'Return') {
      // No action for now
    } else {
      final char = isShift.value ? label.toUpperCase() : label.toLowerCase();
      password.value += char;
      if (isShift.value) {
        isShift.value = false; // Turn off shift after one character
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 2),
      child: ValueListenableBuilder<bool>(
        valueListenable: isShift,
        builder: (context, shift, child) {
          return Material(
            color: (label == 'Shift' && shift) 
                ? const Color(0xFFB4A6FF)
                : Colors.white,
            borderRadius: BorderRadius.circular(6),
            elevation: 1,
            child: InkWell(
              onTap: _onKeyPress,
              borderRadius: BorderRadius.circular(6),
              child: Container(
                height: 46,
                alignment: Alignment.center,
                child: _buildIconOrLabel(shift),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildIconOrLabel(bool shift) {
    if (label == 'Delete') return const Icon(Icons.backspace_outlined, size: 20);
    if (label == 'Shift') return const Icon(Icons.arrow_upward, size: 20);
    if (label == 'Return') return const Icon(Icons.keyboard_return, size: 20);

    final displayLabel = shift ? label.toUpperCase() : label.toLowerCase();

    return Text(
      displayLabel,
      style: GoogleFonts.plusJakartaSans(
        fontSize: label.length > 1 ? 14 : 18,
        fontWeight: FontWeight.w500,
        color: const Color(0xFF2D3142),
      ),
    );
  }
}
