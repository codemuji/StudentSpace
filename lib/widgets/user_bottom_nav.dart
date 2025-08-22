import 'package:flutter/material.dart';
import '../routes/app_routes.dart';

class UserBottomNav extends StatelessWidget {
  final int currentIndex;

  const UserBottomNav({super.key, required this.currentIndex});

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: currentIndex,
      type: BottomNavigationBarType.fixed,
      items: const [
        BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Search'),
        BottomNavigationBarItem(icon: Icon(Icons.favorite), label: 'Favorites'),
        BottomNavigationBarItem(icon: Icon(Icons.book), label: 'Bookings'),
        BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
      ],
      onTap: (index) {
        switch (index) {
          case 0:
            Navigator.pushReplacementNamed(context, AppRoutes.home);
            break;
          case 1:
            Navigator.pushReplacementNamed(context, AppRoutes.favorites);
            break;
          case 2:
            Navigator.pushReplacementNamed(context, AppRoutes.bookings);
            break;
          case 3:
            Navigator.pushReplacementNamed(context, AppRoutes.userProfile);
            break;
        }
      },
    );
  }
}
