import 'package:flutter/material.dart';

class CustomBottomNavBar extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;

  const CustomBottomNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 115,
      child: Stack(
        clipBehavior: Clip.none,
        alignment: Alignment.bottomCenter,
        children: [
          Container(
            height: 90,
            padding: const EdgeInsets.symmetric(horizontal: 15),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(30),
                topRight: Radius.circular(30),
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 20,
                  offset: const Offset(0, -5),
                ),
              ],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    _buildNavItem(
                      index: 4,
                      label: "الخريطة",
                      imagePath: "assets/images/map_nav.png",
                    ),
                    const SizedBox(width: 10),
                    _buildNavItem(
                      index: 3,
                      label: "المتجر",
                      imagePath: "assets/images/store_nav.png",
                    ),
                  ],
                ),
                const SizedBox(width: 60),
                Row(
                  children: [
                    _buildNavItem(
                      index: 1,
                      label: "طلباتي",
                      imagePath: "assets/images/invoice_nav.png",
                    ),
                    const SizedBox(width: 10),
                    _buildNavItem(
                      index: 0,
                      label: "حسابي",
                      imagePath: "assets/images/nav_user.png",
                    ),
                  ],
                ),
              ],
            ),
          ),
          Positioned(
            bottom: 45,
            child: _buildCenterFloatingItem(),
          ),
        ],
      ),
    );
  }

  Widget _buildNavItem({
    required int index,
    required String label,
    required String imagePath,
  }) {
    bool isActive = currentIndex == index;

    return GestureDetector(
      onTap: () => onTap(index),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: isActive ? const Color(0xFF26A9E0) : Colors.transparent,
          borderRadius: BorderRadius.circular(30),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset(
              imagePath,
              width: 22,
              height: 22,
              color: isActive ? Colors.white : const Color(0xFFC5C6CC),
            ),
            if (isActive) ...[
              const SizedBox(width: 8),
              Text(
                label,
                style: const TextStyle(
                  fontFamily: "Norsal",
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  height: 1.2,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildCenterFloatingItem() {
    return GestureDetector(
      onTap: () => onTap(2),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 64,
            height: 64,
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF26A9E0).withOpacity(0.2),
                  blurRadius: 15,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Container(
              padding: const EdgeInsets.all(14),
              decoration: const BoxDecoration(
                color: Color(0xFFE3F6FC),
                shape: BoxShape.circle,
              ),
              child: Image.asset(
                "assets/images/qr_code.png",
                color: const Color(0xFF26A9E0),
              ),
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            "مسح الباركود",
            style: TextStyle(
              fontFamily: "Norsal",
              fontSize: 10,
              fontWeight: FontWeight.w600,
              color: Color(0xFF8286AB),
            ),
          ),
        ],
      ),
    );
  }
}
