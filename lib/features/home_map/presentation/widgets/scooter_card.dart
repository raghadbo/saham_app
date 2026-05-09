import 'package:flutter/material.dart';

class ScooterWidgets {
  static Widget buildExpandedCard({
    required VoidCallback onStartRide,
    required VoidCallback onOptions,
  }) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: const Color(0xFFF2F2F2)),
          boxShadow: const [
            BoxShadow(
                color: Colors.black12, blurRadius: 10, offset: Offset(0, 5))
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 4),
                      const Text("Scooter #12",
                          style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 22,
                              fontFamily: 'Norsal')),
                      const SizedBox(height: 12),
                      Row(children: [
                        Image.asset('assets/images/ic_battery.png', width: 16),
                        const SizedBox(width: 4),
                        const Text("92%",
                            style: TextStyle(
                                color: Color(0xFF27AE60),
                                fontWeight: FontWeight.bold,
                                fontSize: 13)),
                        const SizedBox(width: 16),
                        Image.asset('assets/images/ic_distance.png', width: 16),
                        const SizedBox(width: 4),
                        const Text("تكفي 150 ك.م",
                            style: TextStyle(
                                color: Colors.grey,
                                fontSize: 12,
                                fontFamily: 'Norsal'))
                      ]),
                      const SizedBox(height: 10),
                      Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Image.asset('assets/images/ic_price_tag.png',
                                width: 22),
                            const SizedBox(width: 6),
                            const Text("2",
                                style: TextStyle(
                                    fontWeight: FontWeight.w900,
                                    fontSize: 22,
                                    fontFamily: 'Norsal',
                                    color: Colors.black)),
                            const SizedBox(width: 4),
                            Image.asset('assets/images/saudi_riyal_symbol.png',
                                width: 22),
                            const SizedBox(width: 4),
                            const Text("/ 30 دقيقة",
                                style: TextStyle(
                                    color: Color(0xFF7E8495),
                                    fontSize: 13,
                                    fontFamily: 'Norsal',
                                    fontWeight: FontWeight.w600))
                          ]),
                    ],
                  ),
                ),
                const SizedBox(width: 16),
                Container(
                  width: 120,
                  height: 110,
                  decoration: BoxDecoration(
                      color: const Color(0xFFE2F0FC),
                      borderRadius: BorderRadius.circular(20)),
                  padding: const EdgeInsets.all(10),
                  child: Image.asset('assets/images/blue_scooter_big_img.png',
                      fit: BoxFit.contain),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(30),
                  border: Border.all(color: const Color(0xFFEEEEEE))),
              child: Row(children: const [
                Icon(Icons.radio_button_unchecked,
                    color: Color(0xFFEEEEEE), size: 22),
                SizedBox(width: 12),
                Text("اختيار الباقة",
                    style: TextStyle(
                        fontFamily: 'Norsal',
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF4F4F4F))),
                Spacer(),
                Icon(Icons.arrow_forward_ios_rounded,
                    size: 16, color: Color(0xFFBDBDBD))
              ]),
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                Expanded(
                  flex: 2,
                  child: InkWell(
                    onTap: onStartRide,
                    child: Container(
                      height: 52,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                          color: const Color(0xFF26A9E0),
                          borderRadius: BorderRadius.circular(30)),
                      child: const Text("بدء الرحلة الفردية",
                          style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 15,
                              fontFamily: 'Norsal')),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  flex: 1,
                  child: InkWell(
                    onTap: onOptions,
                    child: Container(
                      height: 52,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                          color: const Color(0xFFE1F5FE),
                          borderRadius: BorderRadius.circular(30)),
                      child: const Text("خيارات إضافية",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                              color: Color(0xFF26A9E0),
                              fontWeight: FontWeight.bold,
                              fontSize: 13,
                              fontFamily: 'Norsal')),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  static Widget buildScanCard({
    required bool isActive,
    required String scooterName,
    required String imagePath,
    VoidCallback? onScanTap,
  }) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Container(
        height: 74,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 15),
        decoration: BoxDecoration(
          color: const Color(0xFFFBFBFB),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
              color: isActive ? const Color(0xFFF2F2F2) : Colors.transparent),
          boxShadow: [
            if (isActive)
              BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 10,
                  offset: const Offset(0, 4))
          ],
        ),
        child: Row(children: [
          Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: const Color(0xFFF0F8FF),
                  border: Border.all(color: const Color(0xFFE0E0E0))),
              padding: const EdgeInsets.all(5),
              child: Image.asset(imagePath, fit: BoxFit.contain)),
          const SizedBox(width: 12),
          Expanded(
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                Text(scooterName,
                    style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                        fontFamily: 'Norsal')),
                const SizedBox(height: 4),
                Row(children: [
                  Image.asset('assets/images/ic_battery.png', width: 14),
                  const SizedBox(width: 4),
                  const Text("92%",
                      style: TextStyle(
                          color: Color(0xFF27AE60),
                          fontSize: 11,
                          fontWeight: FontWeight.bold)),
                  const SizedBox(width: 10),
                  Image.asset('assets/images/ic_distance.png', width: 14),
                  const SizedBox(width: 4),
                  const Text("تكفي 150 ك.م",
                      style: TextStyle(
                          color: Colors.grey,
                          fontSize: 11,
                          fontFamily: 'Norsal'))
                ])
              ])),
          const SizedBox(width: 12),
          GestureDetector(
            onTap: onScanTap,
            child: Container(
                width: 84,
                height: 36,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                    color: const Color(0xFF26A9E0),
                    borderRadius: BorderRadius.circular(30)),
                child: const Text("مسح الباركود",
                    style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 11,
                        fontFamily: 'Norsal'))),
          ),
        ]),
      ),
    );
  }
}
