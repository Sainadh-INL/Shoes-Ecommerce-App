import 'package:flutter/material.dart';
import '../../favorite/screens/favourite_screen.dart';
import '../../notifications/screens/NotificationsScreen.dart';
import 'home_screen.dart';
import '../../profile/screens/profile_screen.dart';
import '../widgets/bottom_nav_bar.dart';

class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({super.key});

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  int _navIndex = 0;

  final List<Widget> _screens = const [
    HomeScreen(),
    FavoritesScreen(),
    SizedBox(), // index 2 reserved for cart button tap — handle separately, or add CartScreen()
    NotificationsScreen(),
    ProfileScreen(),
  ];

  void _onNavTap(int index) {
    if (index == 2) {
      // cart button tapped — navigate to cart screen directly, don't switch tab
      // Navigator.push(context, MaterialPageRoute(builder: (_) => const CartScreen()));
      return;
    }
    setState(() => _navIndex = index);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _navIndex,
        children: _screens,
      ),
      bottomNavigationBar: CustomBottomNavBar(
        currentIndex: _navIndex,
        onTap: _onNavTap,
      ),
    );
  }
}