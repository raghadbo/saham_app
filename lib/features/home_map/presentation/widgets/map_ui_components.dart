import 'package:flutter/material.dart';

class MapUIComponents {
  static Widget buildHowToUseButton() {
    return Container(
      width: 106,
      height: 32,
      padding: const EdgeInsets.symmetric(horizontal: 4),
      decoration: BoxDecoration(
          color: const Color(0xFF26A9E0),
          borderRadius: BorderRadius.circular(2000)),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(
              width: 22,
              height: 22,
              decoration: const BoxDecoration(
                  color: Color(0xFFFFD500), shape: BoxShape.circle),
              child: const Icon(Icons.question_mark,
                  color: Colors.black, size: 14)),
          const Expanded(
              child: Text("كيفية الاستخدام",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                      fontFamily: 'Norsal',
                      color: Colors.white,
                      fontSize: 9,
                      fontWeight: FontWeight.w600)))
        ],
      ),
    );
  }

  static Widget buildTopBar(
      {required VoidCallback onHelpTap, required Key btnKey}) {
    return Container(
        height: 54,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(25),
            boxShadow: [
              BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 10,
                  offset: const Offset(0, 4))
            ]),
        child: Directionality(
            textDirection: TextDirection.rtl,
            child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GestureDetector(
                      key: btnKey,
                      onTap: onHelpTap,
                      child: buildHowToUseButton()),
                  Container(
                      width: 28,
                      height: 28,
                      decoration: const BoxDecoration(shape: BoxShape.circle),
                      child: const Icon(Icons.notifications_none_outlined,
                          color: Colors.grey, size: 24))
                ])));
  }

  static void showOptionsModal(BuildContext context) {
    showModalBottomSheet(
        context: context,
        backgroundColor: Colors.transparent,
        isScrollControlled: true,
        builder: (context) {
          return Container(
              decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius:
                      BorderRadius.vertical(top: Radius.circular(30))),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                        width: 40,
                        height: 4,
                        margin: const EdgeInsets.only(top: 8, bottom: 20),
                        decoration: BoxDecoration(
                            color: Colors.grey[300],
                            borderRadius: BorderRadius.circular(10))),
                    const Text("خيارات إضافية",
                        style: TextStyle(
                            fontFamily: 'Norsal',
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: Colors.black)),
                    const SizedBox(height: 8),
                    const Text("تأكد من قراءة القوانين لتجنب أي رسوم إضافية",
                        style: TextStyle(
                            fontFamily: 'Norsal',
                            fontSize: 14,
                            color: Color(0xFF7E8495))),
                    const SizedBox(height: 24),
                    _buildModalItem(
                        "الرحلات الجماعية",
                        "استمتع بالرحلة مع اصدقائك او الأشخاص القريبين منك",
                        "assets/images/ic_group.png",
                        const Color(0xFFF3F0FF),
                        const Color(0xFF7B61FF)),
                    const SizedBox(height: 12),
                    _buildModalItem(
                        "الموقع",
                        "الوصول إلى موقعك بدقة وسهولة",
                        "assets/images/ic_location.png",
                        const Color(0xFFE0F7FA),
                        const Color(0xFF26A9E0)),
                    const SizedBox(height: 12),
                    _buildModalItem(
                        "التنبيه الصوتي",
                        "استخدم التنبيه الصوتي عند الحاجة لزيادة الأمان",
                        "assets/images/ic_money.png",
                        const Color(0xFFFFF9E1),
                        const Color(0xFFFFD500)),
                    const SizedBox(height: 12),
                    _buildModalItem(
                        "إبلاغ",
                        "إرسال بلاغ عن مشكلة أو حالة طارئة",
                        "assets/images/ic_money.png",
                        const Color(0xFFFFEBEE),
                        const Color(0xFFEB5757)),
                    const SizedBox(height: 20),
                  ],
                ),
              ));
        });
  }

  static Widget _buildModalItem(
      String t, String s, String img, Color bg, Color ic) {
    return Container(
        padding: const EdgeInsets.all(16),
        decoration:
            BoxDecoration(color: bg, borderRadius: BorderRadius.circular(16)),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Expanded(
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                  Text(t,
                      style: const TextStyle(
                          fontFamily: 'Norsal',
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.black)),
                  const SizedBox(height: 4),
                  Text(s,
                      textAlign: TextAlign.right,
                      style: const TextStyle(
                          fontFamily: 'Norsal',
                          fontSize: 12,
                          color: Color(0xFF7E8495)))
                ])),
            const SizedBox(width: 12),
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(color: ic, shape: BoxShape.circle),
              padding: const EdgeInsets.all(9),
              child: Image.asset(img, color: Colors.white, fit: BoxFit.contain),
            )
          ],
        ));
  }

  static Widget circleButton(IconData icon) => Container(
      width: 48,
      height: 48,
      decoration: const BoxDecoration(
          color: Color(0xFF4F4F4F),
          shape: BoxShape.circle,
          boxShadow: [BoxShadow(color: Colors.black26, blurRadius: 10)]),
      child: Icon(icon, color: Colors.white, size: 24));

  static Widget buildBottomNavBar(
      {VoidCallback? onBarcodeTap, int activeIndex = 0}) {
    return Container(
      height: 83,
      decoration: const BoxDecoration(
        color: Color(0xFFFCFCFC),
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(30),
          topRight: Radius.circular(30),
        ),
        boxShadow: [
          BoxShadow(
              color: Colors.black12, blurRadius: 10, offset: Offset(0, -2))
        ],
      ),
      child: Directionality(
        textDirection: TextDirection.rtl,
        child: Stack(
          clipBehavior: Clip.none,
          alignment: Alignment.center,
          children: [
            Positioned(
              bottom: 12,
              left: 0,
              right: 0,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  _navItem(Icons.map_outlined, "الخريطة",
                      isSelected: activeIndex == 0),
                  _navItem(Icons.storefront_outlined, "المتجر",
                      isSelected: activeIndex == 1),
                  const SizedBox(width: 50),
                  _navItem(Icons.receipt_long_outlined, "الطلبات",
                      isSelected: activeIndex == 2),
                  _navItem(Icons.person_outline, "حسابي",
                      isSelected: activeIndex == 3),
                ],
              ),
            ),
            Positioned(
              top: -24,
              child: GestureDetector(
                onTap: onBarcodeTap,
                child: Column(
                  children: [
                    Container(
                      width: 56,
                      height: 56,
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(color: Colors.black12, blurRadius: 8)
                        ],
                      ),
                      padding: const EdgeInsets.all(4),
                      child: Container(
                        decoration: BoxDecoration(
                          color: activeIndex == -1
                              ? const Color(0xFF26A9E0)
                              : const Color(0xFFE3F2FD),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          Icons.qr_code_scanner,
                          color: activeIndex == -1
                              ? Colors.white
                              : const Color(0xFF26A9E0),
                          size: 28,
                        ),
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      "مسح الباركود",
                      style: TextStyle(
                        fontSize: 10,
                        fontFamily: 'Norsal',
                        color: activeIndex == -1
                            ? const Color(0xFF26A9E0)
                            : Colors.grey,
                        fontWeight: activeIndex == -1
                            ? FontWeight.bold
                            : FontWeight.normal,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  static Widget _navItem(IconData icon, String label,
      {bool isSelected = false}) {
    if (isSelected) {
      return Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: const Color(0xFF26A9E0),
          borderRadius: BorderRadius.circular(30),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: Colors.white, size: 20),
            const SizedBox(width: 4),
            Text(label,
                style: const TextStyle(
                    fontSize: 11,
                    fontFamily: 'Norsal',
                    color: Colors.white,
                    fontWeight: FontWeight.bold)),
          ],
        ),
      );
    }
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, color: Colors.grey, size: 24),
        const SizedBox(height: 4),
        Text(label,
            style: const TextStyle(
                fontSize: 10, fontFamily: 'Norsal', color: Colors.grey)),
      ],
    );
  }
}
