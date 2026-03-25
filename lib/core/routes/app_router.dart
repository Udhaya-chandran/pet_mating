import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../features/pet_mating/presentation/pages/login_page.dart';
import '../../features/pet_mating/presentation/pages/dashboard_page.dart';
import '../../features/pet_mating/presentation/pages/profile_creation_page.dart';
import '../../features/pet_mating/presentation/pages/user_profile_page.dart';
import '../../features/pet_mating/presentation/pages/pet_details_page.dart';
import '../../features/pet_mating/presentation/pages/favorites_page.dart';
import '../../features/pet_mating/presentation/pages/pricing_page.dart';
import '../../features/pet_mating/presentation/pages/inquiry_success_page.dart';

class AppRoutes {
  static const String login = '/login';
  static const String register = '/register';
  static const String dashboard = '/dashboard';
  static const String profile = '/profile';
  static const String userProfile = '/user-profile';
  static const String favorites = '/favorites';
  static const String pricing = '/pricing';
  static const String inquirySuccessBase = '/inquiry-success';
  static String inquirySuccess(String id) => '$inquirySuccessBase/$id';
  
  static const String petDetailsBase = '/pet';
  static String petDetails(String id) => '$petDetailsBase/$id';

  static final router = GoRouter(
    initialLocation: login,
    redirect: (context, state) {
      // TODO: Implement StorageService or Riverpod Auth state check here
      return null;
    },
    routes: [
      GoRoute(
        path: login, 
        builder: (context, state) => const LoginPage(),
      ),
      GoRoute(
        path: profile,
        builder: (context, state) => const ProfileCreationPage(),
      ),
      GoRoute(
        path: userProfile,
        builder: (context, state) => const UserProfilePage(),
      ),
      GoRoute(
        path: favorites,
        builder: (context, state) => const FavoritesPage(),
      ),
      GoRoute(
        path: dashboard,
        builder: (context, state) => const DashboardPage(),
      ),
      GoRoute(
        path: '/pet/:id',
        builder: (context, state) {
          final id = state.pathParameters['id'] ?? 'unknown';
          final hideInterest = state.uri.queryParameters['hideInterest'] == 'true';
          return PetDetailsPage(
            petId: id,
            showInterestActions: !hideInterest,
          );
        },
      ),
      GoRoute(
        path: pricing,
        builder: (context, state) => const PricingPage(),
      ),
      GoRoute(
        path: '/inquiry-success/:id',
        builder: (context, state) {
          final id = state.pathParameters['id'] ?? 'unknown';
          return InquirySuccessPage(petId: id);
        },
      ),
    ],
  );
}

// Riverpod provider to inject the router into the app
final appRouterProvider = Provider<GoRouter>((ref) {
  return AppRoutes.router;
});
