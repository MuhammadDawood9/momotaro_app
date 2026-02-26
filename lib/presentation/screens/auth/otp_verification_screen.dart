import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

class OtpVerificationScreen extends StatelessWidget {
  final String phoneNumber;

  const OtpVerificationScreen({
    super.key,
    required this.phoneNumber,
  });

  @override
  Widget build(BuildContext context) {
    final otpCode = ValueNotifier<String>('');

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: const _AuthAppBar(),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            children: [
              const SizedBox(height: 40),
              const _StepIndicator(),
              const SizedBox(height: 8),
              _HeaderSection(phoneNumber: phoneNumber),
              const SizedBox(height: 48),
              _OtpInput(otpCode: otpCode),
              const SizedBox(height: 32),
              const _ResendSection(),
              const Spacer(),
              _ActionSection(otpCode: otpCode),
              _NumericKeyboard(otpCode: otpCode),
              const SizedBox(height: 24),
            ],
          ),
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
  final String phoneNumber;
  const _HeaderSection({required this.phoneNumber});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          'Verify your number',
          textAlign: TextAlign.center,
          style: GoogleFonts.plusJakartaSans(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: const Color(0xFF2D3142),
          ),
        ),
        const SizedBox(height: 12),
        Text(
          "We'll text you on $phoneNumber.",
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

class _OtpInput extends StatelessWidget {
  final ValueNotifier<String> otpCode;
  const _OtpInput({required this.otpCode});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<String>(
      valueListenable: otpCode,
      builder: (context, value, child) {
        return Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(4, (index) {
            final hasValue = index < value.length;
            return Container(
              width: 56,
              height: 56,
              margin: const EdgeInsets.symmetric(horizontal: 8),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: hasValue ? Colors.white : const Color(0xFFF1F1F5),
                borderRadius: BorderRadius.circular(16),
              ),
              child: hasValue
                  ? Text(
                      value[index],
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: const Color(0xFF2D3142),
                      ),
                    )
                  : Container(
                      width: 12,
                      height: 12,
                      decoration: const BoxDecoration(
                        color: Color(0xFFE2E2E9),
                        shape: BoxShape.circle,
                      ),
                    ),
            );
          }),
        );
      },
    );
  }
}

class _ResendSection extends StatelessWidget {
  const _ResendSection();

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: () {},
      child: Text(
        'Send me a new code',
        style: GoogleFonts.plusJakartaSans(
          fontSize: 14,
          fontWeight: FontWeight.w600,
          color: const Color(0xFF7C69EE),
        ),
      ),
    );
  }
}

class _ActionSection extends StatelessWidget {
  final ValueNotifier<String> otpCode;
  const _ActionSection({required this.otpCode});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          width: double.infinity,
          height: 56,
          child: FilledButton(
            onPressed: () => context.push('/set-password'),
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
        const SizedBox(height: 32),
      ],
    );
  }
}

class _NumericKeyboard extends StatelessWidget {
  final ValueNotifier<String> otpCode;
  const _NumericKeyboard({required this.otpCode});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _KeyboardRow(keys: const ['1', '2', '3'], notifier: otpCode),
        _KeyboardRow(keys: const ['4', '5', '6'], notifier: otpCode),
        _KeyboardRow(keys: const ['7', '8', '9'], notifier: otpCode),
        _KeyboardRow(keys: const ['', '0', 'delete'], notifier: otpCode),
      ],
    );
  }
}

class _KeyboardRow extends StatelessWidget {
  final List<String> keys;
  final ValueNotifier<String> notifier;

  const _KeyboardRow({required this.keys, required this.notifier});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: keys
          .map((key) => Expanded(
                child: _KeyboardKey(label: key, notifier: notifier),
              ))
          .toList(),
    );
  }
}

class _KeyboardKey extends StatelessWidget {
  final String label;
  final ValueNotifier<String> notifier;

  const _KeyboardKey({required this.label, required this.notifier});

  void _onKeyPress() {
    if (label == 'delete') {
      if (notifier.value.isNotEmpty) {
        notifier.value = notifier.value.substring(0, notifier.value.length - 1);
      }
    } else if (notifier.value.length < 4) {
      notifier.value += label;
    }
  }

  @override
  Widget build(BuildContext context) {
    if (label.isEmpty) return const SizedBox();

    return InkWell(
      onTap: _onKeyPress,
      child: Container(
        height: 60,
        alignment: Alignment.center,
        child: label == 'delete'
            ? const Icon(Icons.backspace_outlined, color: Color(0xFF2D3142))
            : Text(
                label,
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 24,
                  fontWeight: FontWeight.w500,
                  color: const Color(0xFF2D3142),
                ),
              ),
      ),
    );
  }
}
