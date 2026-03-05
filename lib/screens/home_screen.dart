 import 'package:bookdz/screens/homepage.dart';
import 'package:bookdz/screens/profile.dart';
import 'package:bookdz/screens/upload_book.dart';
import 'package:bookdz/screens/users.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  final List<Widget> _pages = [
    HomePage(),
    Users(),
    AddBookPage(),
    ProfilePage(),
    ];

  final Color activeColor = const Color.fromRGBO(246, 55, 63, 1.000);
  final Color inactiveColor = const Color.fromRGBO(160, 160, 204, 1.000);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromRGBO(30, 30, 42, 1.000),

      // 🔹 تبديل الصفحات بدون تغيير BottomNav
      body: IndexedStack(
        index: _currentIndex,
        children: _pages,
      ),

      bottomNavigationBar: Container(
        height: 65,
        margin: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: const Color.fromRGBO(38, 37, 48, 1.000),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [

            _navItem(
              icon: Icons.person,
              index: 1,
            ),

            _navItem(
              icon: Icons.shopping_bag,
              index: 3,
            ),

            _navItem(
              icon: Icons.bookmark,
              index: 2,
            ),

            _navItem(
              icon: Icons.home,
              index: 0,
              isMain: true,
            ),
          ],
        ),
      ),
    );
  }

  // 🔹 Widget موحد للأيقونات
  Widget _navItem({
    required IconData icon,
    required int index,
    bool isMain = false,
  }) {
    bool isActive = _currentIndex == index;

    return IconButton(
      onPressed: () {
        setState(() {
          _currentIndex = index;
        });
      },
      icon: Icon(icon, size: 30),
      color: isActive ? activeColor : inactiveColor,
      style: isMain && isActive
          ? IconButton.styleFrom(
              backgroundColor: activeColor,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            )
          : null,
    );
  }
}
