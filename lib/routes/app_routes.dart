// Routes constants for the app
class AppRoutes {
  // Auth Routes
  static const String login = '/login';
  static const String register = '/register';
  static const String forgotPassword = '/forgot-password';

  // User Routes
  static const String home = '/home';
  static const String pgDetails = '/pg-details';
  static const String bookings = '/bookings';
  static const String userProfile = '/user-profile';
  static const String favorites = '/favorites';
  static const String searchResults = '/search-results';

  // Owner Routes
  static const String ownerDashboard = '/owner-dashboard';
  static const String addEditPg = '/add-edit-pg';
  static const String bookingRequests = '/booking-requests';
  static const String ownerProfile = '/owner-profile';
  static const String pgManagement = '/pg-management';

  // Private constructor to prevent instantiation
  AppRoutes._();
}
