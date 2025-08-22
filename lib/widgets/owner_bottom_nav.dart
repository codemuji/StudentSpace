import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../routes/app_routes.dart';

class OwnerBottomNav extends StatelessWidget {
  final int currentIndex;

  const OwnerBottomNav({super.key, required this.currentIndex});

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: currentIndex,
      selectedItemColor: AppColors.primaryBlue,
      unselectedItemColor: Colors.grey,
      type: BottomNavigationBarType.fixed,
      items: const [
        BottomNavigationBarItem(
          icon: Icon(Icons.dashboard),
          label: 'Dashboard',
        ),
        BottomNavigationBarItem(icon: Icon(Icons.home_work), label: 'My PGs'),
        BottomNavigationBarItem(
          icon: Icon(Icons.book_online),
          label: 'Bookings',
        ),
        BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
      ],
      onTap: (index) {
        if (index == currentIndex) return;

        switch (index) {
          case 0:
            Navigator.pushReplacementNamed(context, AppRoutes.ownerDashboard);
            break;
          case 1:
            Navigator.pushReplacementNamed(context, AppRoutes.pgManagement);
            break;
          case 2:
            Navigator.pushReplacementNamed(context, AppRoutes.bookingRequests);
            break;
          case 3:
            Navigator.pushReplacementNamed(context, AppRoutes.ownerProfile);
            break;
        }
      },
    );
  }
}
