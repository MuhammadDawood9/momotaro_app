import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            children: [
              Spacer(flex: 2),
              _LogoSection(),
              Spacer(flex: 1),
              _HeaderSection(),
              Spacer(flex: 1),
              _IllustrationSection(),
              Spacer(flex: 2),
              _ActionSection(),
              SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}

class _LogoSection extends StatelessWidget {
  const _LogoSection();

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      'assets/images/logo.png',
      height: 48,
    );
  }
}

class _HeaderSection extends StatelessWidget {
  const _HeaderSection();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        RichText(
          textAlign: TextAlign.center,
          text: TextSpan(
            style: GoogleFonts.plusJakartaSans(
              fontSize: 32,
              fontWeight: FontWeight.bold,
              color: const Color(0xFF2D3142),
            ),
            children: const [
              TextSpan(text: 'Welcome to\n'),
              TextSpan(
                text: 'Momotaro UI Kit',
                style: TextStyle(color: Color(0xFF7C69EE)),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        Text(
          'The best UI Kit for your next\nhealth and fitness project!',
          textAlign: TextAlign.center,
          style: GoogleFonts.plusJakartaSans(
            fontSize: 16,
            color: const Color(0xFF9C9EB9),
            height: 1.5,
          ),
        ),
      ],
    );
  }
}

class _IllustrationSection extends StatelessWidget {
  const _IllustrationSection();

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      'assets/images/onboarding_illustration.png',
      fit: BoxFit.contain,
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
            onPressed: () => context.push('/mobile-number'),
            style: FilledButton.styleFrom(
              backgroundColor: const Color(0xFF7C69EE),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
            ),
            child: Text(
              'Get Started',
              style: GoogleFonts.plusJakartaSans(
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
        const SizedBox(height: 24),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Already have account? ',
              style: GoogleFonts.plusJakartaSans(
                fontSize: 14,
                color: const Color(0xFF2D3142),
              ),
            ),
            TextButton(
              onPressed: () {},
              style: TextButton.styleFrom(
                padding: EdgeInsets.zero,
                minimumSize: Size.zero,
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              ),
              child: Text(
                'Sign in',
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFF7C69EE),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
