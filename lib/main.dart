import 'package:flutter/material.dart';
import 'package:marketplace/features/admin/admin_users_screen.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import 'core/theme/app_theme.dart';
import 'core/theme/theme_service.dart';
import 'core/mock/mock_data.dart';
import 'features/auth/splash_screen.dart';
import 'features/auth/onboarding_screen.dart';
import 'features/auth/login_screen.dart';
import 'features/auth/signup_screen.dart';
import 'features/customer/home_screen.dart';
import 'features/customer/categories_screen.dart';
import 'features/customer/service_detail_screen.dart';
import 'features/customer/provider_select_screen.dart';
import 'features/customer/booking_flow_screen.dart';
import 'features/customer/my_bookings_screen.dart';
import 'features/customer/notifications_screen.dart';
import 'features/customer/chat_screen.dart';
import 'features/customer/profile_screen.dart';
import 'features/customer/saved_addresses_screen.dart';
import 'features/provider/provider_dashboard_screen.dart';
import 'features/provider/provider_add_service_screen.dart';
import 'features/provider/provider_manage_services_screen.dart';
import 'features/provider/provider_manage_bookings_screen.dart';
import 'features/provider/provider_earnings_screen.dart';
import 'features/provider/provider_profile_screen.dart';
import 'features/admin/admin_dashboard_screen.dart';
import 'services/auth/auth_provider.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ThemeService()),
        ChangeNotifierProvider(create: (_) => MockData()),
        ChangeNotifierProvider(create: (_) => AuthProvider()),
      ],
      child: const ProtoServeApp(),
    ),
  );
}

class ProtoServeApp extends StatelessWidget {
  const ProtoServeApp({super.key});

  @override
  Widget build(BuildContext context) {
    final themeService = Provider.of<ThemeService>(context);

    return MaterialApp.router(
      title: 'ProtoServe',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: themeService.themeMode,
      routerConfig: _router,
    );
  }
}

final GoRouter _router = GoRouter(
  initialLocation: '/splash',
  routes: [
    // Auth & Onboarding
    GoRoute(path: '/splash', builder: (context, state) => const SplashScreen()),
    GoRoute(path: '/onboarding', builder: (context, state) => const OnboardingScreen()),
    GoRoute(path: '/login', builder: (context, state) => const LoginScreen()),
    GoRoute(path: '/signup', builder: (context, state) => const SignupScreen()),

    // Customer Suite
    GoRoute(path: '/home', builder: (context, state) => const HomeScreen()),
    GoRoute(path: '/categories', builder: (context, state) => const CategoriesScreen()),
    GoRoute(path: '/service-detail/:id', builder: (context, state) => ServiceDetailScreen(id: state.pathParameters['id']!)),
    GoRoute(path: '/provider-select/:serviceId', builder: (context, state) => ProviderSelectScreen(serviceId: state.pathParameters['serviceId']!)),
    GoRoute(path: '/booking-flow', builder: (context, state) => const BookingFlowScreen()),
    GoRoute(path: '/my-bookings', builder: (context, state) => const MyBookingsScreen()),
    GoRoute(path: '/notifications', builder: (context, state) => const NotificationsScreen()),
    GoRoute(path: '/chat/:id', builder: (context, state) => ChatScreen(providerId: state.pathParameters['id']!)),
    GoRoute(path: '/profile', builder: (context, state) => const ProfileScreen()),
    GoRoute(path: '/saved-addresses', builder: (context, state) => const SavedAddressesScreen()),

    // Provider Suite
    GoRoute(path: '/provider-dashboard', builder: (context, state) => const ProviderDashboardScreen()),
    GoRoute(path: '/provider-add-service', builder: (context, state) => const ProviderAddServiceScreen()),
    GoRoute(path: '/provider-manage-services', builder: (context, state) => const ProviderManageServicesScreen()),
    GoRoute(path: '/provider-manage-bookings', builder: (context, state) => const ProviderManageBookingsScreen()),
    GoRoute(path: '/provider-earnings', builder: (context, state) => const ProviderEarningsScreen()),
    GoRoute(path: '/provider-profile', builder: (context, state) => const ProviderProfileScreen()),

    // Admin Suite
    GoRoute(path: '/admin-dashboard', builder: (context, state) => const AdminDashboardScreen()),
    GoRoute(path: '/admin-users', builder: (context, state) => const AdminUsersScreen()),
  ],
);
