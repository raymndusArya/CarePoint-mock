import 'package:flutter/material.dart';
import 'package:carepoint/models/bottom_bar_models.dart';

class BottomBar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;
  final List<BottomBarItem> items;

  const BottomBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
    this.items = bottomBarItems,
  });

  static const barColor = Color(0xFF4A6659);

  @override
  Widget build(BuildContext context) {
    final count = items.length;

    // posisi pill: -1 (paling kiri) sampai 1 (paling kanan)
    final alignX = -1 + (2 * currentIndex / (count - 1));

    return Container(
      height: 64,
      padding: const EdgeInsets.all(6),
      decoration: BoxDecoration(
        color: barColor,
        borderRadius: BorderRadius.circular(40),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.18),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Stack(
        children: [
          // Pill yang "berjalan" ke item aktif
          AnimatedAlign(
            alignment: Alignment(alignX, 0),
            duration: const Duration(milliseconds: 350),
            curve: Curves.easeOutCubic,
            child: FractionallySizedBox(
              widthFactor: 1 / count,
              heightFactor: 1,
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.25),
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
            ),
          ),

          // Ikon-ikon
          Row(
            children: List.generate(count, (i) {
              final selected = i == currentIndex;
              return Expanded(
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () => onTap(i),
                  child: Center(
                    child: AnimatedScale(
                      scale: selected ? 1.1 : 1.0,
                      duration: const Duration(milliseconds: 250),
                      child: Icon(
                        selected ? items[i].activeIcon : items[i].icon,
                        size: 28,
                        color: selected
                            ? Colors.white
                            : Colors.white.withOpacity(0.75),
                      ),
                    ),
                  ),
                ),
              );
            }),
          ),
        ],
      ),
    );
  }
}