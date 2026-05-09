import 'package:flutter/material.dart';
import 'package:saham_app/features/home_map/presentation/pages/user_map_screen.dart';
import 'package:saham_app/features/profile/presentation/widgets/custom_bottom_nav_bar.dart';
import 'profile_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 4;

  final List<Widget> _pages = [
    const ProfileScreen(),
    const Center(child: Text("طلباتي")),
    const Center(child: Text("مسح")),
    const Center(child: Text("المتجر")),
    const UserMapScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: const Color(0xFFF5F5F5),
        extendBody: true,
        body: IndexedStack(
          index: _selectedIndex,
          children: _pages,
        ),
        bottomNavigationBar: CustomBottomNavBar(
          currentIndex: _selectedIndex,
          onTap: (index) {
            setState(() {
              _selectedIndex = index;
            });
          },
        ),
      ),
    );
  }
}
