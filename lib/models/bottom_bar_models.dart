import 'package:flutter/material.dart';

// Model for a single bottom bar item
class BottomBarItem {
  final IconData icon;
  final IconData activeIcon;

  const BottomBarItem({
    required this.icon,
    required this.activeIcon,
  });
}

// Data for the bottom bar items
const List<BottomBarItem> bottomBarItems = [
  BottomBarItem(
    icon: Icons.home_outlined,
    activeIcon: Icons.home_rounded,
  ),
  BottomBarItem(
    icon: Icons.menu_book_outlined,
    activeIcon: Icons.menu_book_rounded,
  ),
  BottomBarItem(
    icon: Icons.chat_bubble_outline,
    activeIcon: Icons.chat_bubble_rounded,
  ),
  BottomBarItem(
    icon: Icons.person_outline,
    activeIcon: Icons.person_rounded,
  ),
];