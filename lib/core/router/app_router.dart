import 'package:go_router/go_router.dart';
import '../../presentation/screens/onboarding/onboarding_screen.dart';
import '../../presentation/screens/profile_setup/profile_picture_screen.dart';
import '../../presentation/screens/profile_setup/interests_screen.dart';
import '../../presentation/screens/profile_setup/goals_screen.dart';
import '../../presentation/screens/profile_setup/gender_screen.dart';
import '../../presentation/screens/profile_setup/fitness_level_screen.dart';
import '../../presentation/screens/profile_setup/notification_screen.dart';
import '../../presentation/screens/profile_setup/weight_screen.dart';
import '../../presentation/screens/profile_setup/ready_to_go_screen.dart';
import '../../presentation/screens/auth/mobile_number_screen.dart';
import '../../presentation/screens/auth/otp_verification_screen.dart';
import '../../presentation/screens/auth/set_password_screen.dart';
import '../../presentation/screens/auth/fingerprint_screen.dart';
import '../../presentation/screens/podcast/podcast_screen.dart';
import '../../presentation/screens/podcast/podcast_details_screen.dart';

class AppRouter {
  static final router = GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) => const OnboardingScreen(),
      ),
      GoRoute(
        path: '/mobile-number',
        builder: (context, state) => const MobileNumberScreen(),
      ),
      GoRoute(
        path: '/otp-verification',
        builder: (context, state) {
          final phoneNumber = state.extra as String? ?? '08223780727';
          return OtpVerificationScreen(phoneNumber: phoneNumber);
        },
      ),
      GoRoute(
        path: '/set-password',
        builder: (context, state) => const SetPasswordScreen(),
      ),
      GoRoute(
        path: '/fingerprint',
        builder: (context, state) => const FingerprintScreen(),
      ),
      GoRoute(
        path: '/profile-picture',
        builder: (context, state) => const ProfilePictureScreen(),
      ),
      GoRoute(
        path: '/interests',
        builder: (context, state) => const InterestsScreen(),
      ),
      GoRoute(
        path: '/goals',
        builder: (context, state) => const GoalsScreen(),
      ),
      GoRoute(
        path: '/gender',
        builder: (context, state) => const GenderScreen(),
      ),
      GoRoute(
        path: '/fitness-level',
        builder: (context, state) => const FitnessLevelScreen(),
      ),
      GoRoute(
        path: '/notification',
        builder: (context, state) => const NotificationScreen(),
      ),
      GoRoute(
        path: '/weight',
        builder: (context, state) => const WeightScreen(),
      ),
      GoRoute(
        path: '/ready-to-go',
        builder: (context, state) => const ReadyToGoScreen(),
      ),
      GoRoute(
        path: '/podcast',
        builder: (context, state) => const PodcastScreen(),
      ),
      GoRoute(
        path: '/podcast-details',
        builder: (context, state) => const PodcastDetailsScreen(),
      ),
    ],
  );
}
