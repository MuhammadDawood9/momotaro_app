import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:country_picker/country_picker.dart';

class MobileNumberScreen extends StatelessWidget {
  const MobileNumberScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final selectedCountry = ValueNotifier<Country?>(null);
    final phoneNumber = ValueNotifier<String>('');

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
              const _HeaderSection(),
              const SizedBox(height: 48),
              _PhoneInput(
                country: selectedCountry,
                phoneNumber: phoneNumber,
              ),
              const Spacer(),
              _ActionSection(
                country: selectedCountry,
                phoneNumber: phoneNumber,
              ),
              _NumericKeyboard(phoneNumber: phoneNumber),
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
      actions: [
        TextButton(
          onPressed: () => context.push('/otp-verification'),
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
    return Column(
      children: [
        Text(
          'Let’s start with your\nmobile number',
          textAlign: TextAlign.center,
          style: GoogleFonts.plusJakartaSans(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: const Color(0xFF2D3142),
          ),
        ),
        const SizedBox(height: 12),
        Text(
          'Number we can use to reach you',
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

class _PhoneInput extends StatelessWidget {
  final ValueNotifier<Country?> country;
  final ValueNotifier<String> phoneNumber;

  const _PhoneInput({required this.country, required this.phoneNumber});

  void _openCountryPicker(BuildContext context) {
    showCountryPicker(
      context: context,
      countryListTheme: CountryListThemeData(
        borderRadius: BorderRadius.circular(20),
        inputDecoration: InputDecoration(
          hintText: 'Search',
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(
              color: const Color(0xFF7C69EE).withOpacity(0.5),
            ),
          ),
        ),
      ),
      onSelect: (newCountry) => country.value = newCountry,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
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
          GestureDetector(
            onTap: () => _openCountryPicker(context),
            child: ValueListenableBuilder<Country?>(
              valueListenable: country,
              builder: (context, value, child) {
                if (value == null) {
                  return Row(
                    children: [
                      Text(
                        'Select Country',
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: const Color(0xFF9C9EB9),
                        ),
                      ),
                      const Icon(Icons.arrow_drop_down, color: Color(0xFF9C9EB9)),
                    ],
                  );
                }
                return Row(
                  children: [
                    Text(value.flagEmoji, style: const TextStyle(fontSize: 24)),
                    const SizedBox(width: 8),
                    Text(
                      '+${value.phoneCode}',
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: const Color(0xFF2D3142),
                      ),
                    ),
                    const Icon(Icons.arrow_drop_down, color: Color(0xFF9C9EB9)),
                  ],
                );
              },
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: ValueListenableBuilder<String>(
              valueListenable: phoneNumber,
              builder: (context, value, child) => Text(
                value,
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: const Color(0xFF2D3142),
                  letterSpacing: 1.5,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ActionSection extends StatelessWidget {
  final ValueNotifier<Country?> country;
  final ValueNotifier<String> phoneNumber;

  const _ActionSection({required this.country, required this.phoneNumber});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          width: double.infinity,
          height: 56,
          child: FilledButton(
            onPressed: () {
              final code = country.value?.phoneCode ?? '';
              final fullNumber = '+$code${phoneNumber.value}';
              context.push('/otp-verification', extra: fullNumber);
            },
            style: FilledButton.styleFrom(
              backgroundColor: const Color(0xFF7C69EE),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
            ),
            child: Text(
              'Verify Now',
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
  final ValueNotifier<String> phoneNumber;

  const _NumericKeyboard({required this.phoneNumber});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _KeyboardRow(keys: const ['1', '2', '3'], notifier: phoneNumber),
        _KeyboardRow(keys: const ['4', '5', '6'], notifier: phoneNumber),
        _KeyboardRow(keys: const ['7', '8', '9'], notifier: phoneNumber),
        _KeyboardRow(keys: const ['', '0', 'delete'], notifier: phoneNumber),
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
    } else {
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
