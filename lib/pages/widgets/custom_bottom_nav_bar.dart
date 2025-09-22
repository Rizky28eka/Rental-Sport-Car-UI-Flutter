import 'package:flutter/material.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class CustomBottomNavBar extends StatelessWidget {
  final int selectedIndex;
  final Function(int) onItemTapped;

  const CustomBottomNavBar({
    super.key,
    required this.selectedIndex,
    required this.onItemTapped,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(30),
          topRight: Radius.circular(30),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.2),
            spreadRadius: 5,
            blurRadius: 10,
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(30),
          topRight: Radius.circular(30),
        ),
        child: BottomNavigationBar(
          items: <BottomNavigationBarItem>[
            BottomNavigationBarItem(
              icon: Image.asset('assets/icons/home.png', width: 6.w, color: selectedIndex == 0 ? const Color.fromARGB(255, 255, 164, 7) : Colors.grey),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: Image.asset('assets/icons/calendar.png', width: 6.w, color: selectedIndex == 1 ? const Color.fromARGB(255, 255, 164, 7) : Colors.grey),
              label: 'History',
            ),
            BottomNavigationBarItem(
              icon: Image.asset('assets/icons/bell.png', width: 6.w, color: selectedIndex == 2 ? const Color.fromARGB(255, 255, 164, 7) : Colors.grey),
              label: 'Notifications',
            ),
            BottomNavigationBarItem(
              icon: Image.asset('assets/icons/bookmark.png', width: 6.w, color: selectedIndex == 3 ? const Color.fromARGB(255, 255, 164, 7) : Colors.grey),
              label: 'Profile',
            ),
          ],
          currentIndex: selectedIndex,
          selectedItemColor: const Color.fromARGB(255, 255, 164, 7),
          unselectedItemColor: Colors.grey,
          onTap: onItemTapped,
          type: BottomNavigationBarType.fixed,
          showSelectedLabels: false,
          showUnselectedLabels: false,
        ),
      ),
    );
  }
}
