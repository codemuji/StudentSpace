import 'package:flutter/material.dart';
import 'routes/app_routes.dart';
import 'screens/splash_screen.dart';
import 'screens/auth/login_screen.dart';
import 'screens/auth/register_screen.dart';
import 'screens/auth/forgot_password_screen.dart';
import 'screens/user/home_screen.dart';
import 'screens/user/pg_details_screen.dart';
import 'screens/user/bookings_screen.dart';
import 'screens/user/user_profile_screen.dart';
import 'screens/user/favorites_screen.dart';
import 'screens/user/search_results_screen.dart';
import 'screens/owner/owner_dashboard_screen.dart';
import 'screens/owner/add_edit_pg_screen.dart';
import 'screens/owner/booking_requests_screen.dart';
import 'screens/owner/owner_profile_screen.dart';
import 'screens/owner/pg_management_screen.dart';
import 'theme/app_colors.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'PG Finder',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.primaryBlue,
          primary: AppColors.primaryBlue,
          secondary: AppColors.primaryGreen,
        ),
        useMaterial3: true,
        scaffoldBackgroundColor: AppColors.backgroundColor,
        appBarTheme: const AppBarTheme(
          backgroundColor: AppColors.primaryBlue,
          foregroundColor: Colors.white,
          elevation: 0,
        ),
        textTheme: const TextTheme(
          bodyLarge: TextStyle(color: AppColors.primaryText),
          bodyMedium: TextStyle(color: AppColors.secondaryText),
        ),
      ),
      home: const SplashScreen(),
      routes: {
        AppRoutes.login: (context) => const LoginScreen(),
        AppRoutes.register: (context) => const RegisterScreen(),
        AppRoutes.forgotPassword: (context) => const ForgotPasswordScreen(),
        AppRoutes.home: (context) => const HomeScreen(),
        AppRoutes.pgDetails: (context) => const PGDetailsScreen(),
        AppRoutes.bookings: (context) => const BookingsScreen(),
        AppRoutes.userProfile: (context) => const UserProfileScreen(),
        AppRoutes.favorites: (context) => const FavoritesScreen(),
        AppRoutes.searchResults: (context) => const SearchResultsScreen(),
        AppRoutes.ownerDashboard: (context) => const OwnerDashboardScreen(),
        AppRoutes.addEditPg: (context) => const AddEditPGScreen(),
        AppRoutes.bookingRequests: (context) => const BookingRequestsScreen(),
        AppRoutes.ownerProfile: (context) => const OwnerProfileScreen(),
        AppRoutes.pgManagement: (context) => const PGManagementScreen(),
      },
    );
  }
}
