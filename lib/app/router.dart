import 'package:go_router/go_router.dart';
import '../features/auth/presentation/auth_screen.dart';
import '../features/auth/presentation/onboarding_screen.dart';
import '../features/auth/presentation/splash_screen.dart';
import '../features/home/presentation/home_screen.dart';
import '../features/discovery/presentation/discovery_screen.dart';
import '../features/discovery/presentation/business_details_screen.dart';
import '../features/enquiries/presentation/customer_enquiries_screen.dart';
import '../features/enquiries/presentation/provider_enquiries_screen.dart';
import '../features/favorites/presentation/favorites_screen.dart';
import '../features/profile/presentation/profile_edit_screen.dart';
import '../features/profile/presentation/profile_screen.dart';
import '../features/reviews/presentation/review_screen.dart';
import '../features/provider/presentation/business_form_screen.dart';
import '../features/provider/presentation/provider_business_screen.dart';
import '../features/provider/presentation/provider_businesses_screen.dart';
import '../features/provider/presentation/services_management_screen.dart';
import '../shared/widgets/app_shell.dart';

final appRouter = GoRouter(
  initialLocation: '/splash',
  routes: [
    GoRoute(path: '/splash', builder: (context, state) => const SplashScreen()),
    GoRoute(
      path: '/welcome',
      builder: (context, state) => const OnboardingScreen(),
    ),
    GoRoute(path: '/auth', builder: (context, state) => const AuthScreen()),
    GoRoute(
      path: '/enquiries',
      builder: (context, state) => const CustomerEnquiriesScreen(),
    ),
    GoRoute(
      path: '/enquiries/:enquiryId/review',
      builder: (context, state) =>
          ReviewScreen(enquiryId: state.pathParameters['enquiryId']!),
    ),
    GoRoute(
      path: '/business/:businessId',
      builder: (context, state) => BusinessDetailsScreen(
        businessId: state.pathParameters['businessId']!,
      ),
    ),
    GoRoute(
      path: '/profile/edit',
      builder: (context, state) => const ProfileEditScreen(),
    ),
    GoRoute(
      path: '/provider/businesses',
      builder: (context, state) => const ProviderBusinessesScreen(),
    ),
    GoRoute(
      path: '/provider/businesses/new',
      builder: (context, state) => const BusinessFormScreen(),
    ),
    GoRoute(
      path: '/provider/business/:businessId',
      builder: (context, state) => ProviderBusinessScreen(
        businessId: state.pathParameters['businessId']!,
      ),
    ),
    GoRoute(
      path: '/provider/business/:businessId/edit',
      builder: (context, state) =>
          BusinessFormScreen(businessId: state.pathParameters['businessId']!),
    ),
    GoRoute(
      path: '/provider/business/:businessId/services',
      builder: (context, state) => ServicesManagementScreen(
        businessId: state.pathParameters['businessId']!,
      ),
    ),
    GoRoute(
      path: '/provider/business/:businessId/enquiries',
      builder: (context, state) => ProviderEnquiriesScreen(
        businessId: state.pathParameters['businessId']!,
      ),
    ),
    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) =>
          AppShell(navigationShell: navigationShell),
      branches: [
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/home',
              builder: (context, state) => const HomeScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/discover',
              builder: (context, state) => const DiscoveryScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/saved',
              builder: (context, state) => const FavoritesScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/profile',
              builder: (context, state) => const ProfileScreen(),
            ),
          ],
        ),
      ],
    ),
  ],
);
