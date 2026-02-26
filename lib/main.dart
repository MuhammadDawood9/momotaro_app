import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'core/router/app_router.dart';

void main() {
  runApp(const MomotaroApp());
}

class MomotaroApp extends StatelessWidget {
  const MomotaroApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Momotaro Health & Fitness',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF7C69EE),
          primary: const Color(0xFF7C69EE),
        ),
        textTheme: GoogleFonts.plusJakartaSansTextTheme(),
      ),
      routerConfig: AppRouter.router,
    );
  }
}
