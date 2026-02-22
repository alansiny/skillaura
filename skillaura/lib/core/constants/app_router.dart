import 'package:go_router/go_router.dart';

import '../../domain/entities/job.dart';
import '../../presentation/pages/auth/login_screen.dart';
import '../../presentation/pages/auth/register_screen.dart';
import '../../presentation/pages/dashboard/dashboard_screen.dart';
import '../../presentation/pages/interview/english_practice_screen.dart';
import '../../presentation/pages/interview/interview_hub_screen.dart';
import '../../presentation/pages/interview/mock_interview_screen.dart';
import '../../presentation/pages/jobs/job_detail_screen.dart';
import '../../presentation/pages/jobs/jobs_screen.dart';
import '../../presentation/pages/onboarding/onboarding_screen.dart';
import '../../presentation/pages/onboarding/splash_screen.dart';
import '../../presentation/pages/profile/profile_screen.dart';
import '../../presentation/pages/shell/main_shell.dart';
import '../constants/app_constants.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: AppConstants.routeSplash,
  routes: [
    GoRoute(
      path: AppConstants.routeSplash,
      builder: (context, state) => const SplashScreen(),
    ),
    GoRoute(
      path: AppConstants.routeOnboarding,
      builder: (context, state) => const OnboardingScreen(),
    ),
    GoRoute(
      path: AppConstants.routeLogin,
      builder: (context, state) => const LoginScreen(),
    ),
    GoRoute(
      path: AppConstants.routeRegister,
      builder: (context, state) => const RegisterScreen(),
    ),
    ShellRoute(
      builder: (context, state, child) => MainShell(child: child),
      routes: [
        GoRoute(
          path: '/${AppConstants.routeDashboard}',
          builder: (context, state) => const DashboardScreen(),
        ),
        GoRoute(
          path: '/${AppConstants.routeJobs}',
          builder: (context, state) => const JobsScreen(),
          routes: [
            GoRoute(
              path: AppConstants.routeJobDetail,
              builder: (context, state) {
                final job = state.extra as Job;
                return JobDetailScreen(job: job);
              },
            ),
          ],
        ),
        GoRoute(
          path: '/${AppConstants.routeInterviewHub}',
          builder: (context, state) => const InterviewHubScreen(),
          routes: [
            GoRoute(
              path: AppConstants.routeEnglishPractice,
              builder: (context, state) => const EnglishPracticeScreen(),
            ),
            GoRoute(
              path: AppConstants.routeMockInterview,
              builder: (context, state) => const MockInterviewScreen(),
            ),
          ],
        ),
        GoRoute(
          path: '/${AppConstants.routeProfile}',
          builder: (context, state) => const ProfileScreen(),
        ),
      ],
    ),
  ],
);

