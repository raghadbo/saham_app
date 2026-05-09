import 'package:flutter/material.dart';

class ProfileStatsRow extends StatelessWidget {
  final String tripsCount;
  final String totalDistance;

  const ProfileStatsRow({
    super.key,
    required this.tripsCount,
    required this.totalDistance,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: StatCard(
            title: "عدد الرحلات",
            value: tripsCount,
            unit: "رحلة",
            bgColor: const Color(0xFFFFFBE6),
            iconColor: const Color(0xFFFED700),
            imagePath: "assets/images/scooter_icon.png",
            icon: Icons.electric_scooter,
            valueColor: const Color(0xFFEFCB03),
            unitColor: const Color(0xFF8286AB),
            isImage: true,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: StatCard(
            title: "المسافة المقطوعة",
            value: totalDistance,
            unit: "كم",
            bgColor: const Color(0xFFF4FCFF),
            iconColor: const Color(0xFF26A9E0),
            imagePath: "assets/images/icon01.png",
            icon: Icons.route,
            valueColor: const Color(0xFF26A9E0),
            unitColor: const Color(0xFF8286AB),
            isImage: true,
          ),
        ),
      ],
    );
  }
}

class StatCard extends StatelessWidget {
  final String title;
  final String value;
  final String unit;
  final Color bgColor;
  final Color iconColor;
  final IconData icon;
  final String? imagePath;
  final Color valueColor;
  final Color unitColor;
  final bool isImage;

  const StatCard({
    super.key,
    required this.title,
    required this.value,
    required this.unit,
    required this.bgColor,
    required this.iconColor,
    required this.icon,
    this.imagePath,
    required this.valueColor,
    required this.unitColor,
    this.isImage = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 99, //
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 30,
                height: 30,
                decoration: BoxDecoration(
                  color: iconColor,
                  shape: BoxShape.circle,
                ),
                alignment: Alignment.center,
                child: isImage && imagePath != null
                    ? Image.asset(
                        imagePath!,
                        width: 14,
                        height: 16,
                        fit: BoxFit.contain,
                      )
                    : Icon(icon, size: 15, color: Colors.white),
              ),
              const SizedBox(width: 6),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  fontFamily: 'Norsal',
                  height: 20 / 12,
                  letterSpacing: -0.1,
                  color: Color(0xFF030712),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Text(
                value,
                style: TextStyle(
                  fontSize: 18, //
                  fontWeight: FontWeight.w500,
                  fontFamily: 'Norsal',
                  height: 20 / 18,
                  letterSpacing: -0.1,
                  color: valueColor,
                ),
              ),
              const SizedBox(width: 2),
              Text(
                unit,
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w500,
                  fontFamily: 'Norsal',
                  height: 20 / 10,
                  letterSpacing: -0.1,
                  color: unitColor,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
