import 'package:flutter/material.dart';

class PackagesScreen extends StatefulWidget {
  const PackagesScreen({super.key});

  @override
  State<PackagesScreen> createState() => _PackagesScreenState();
}

class _PackagesScreenState extends State<PackagesScreen> {
  int selectedTabIndex = 0;
  int selectedPackageIndex = 1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: true,
        automaticallyImplyLeading: false,
        title: const Text(
          "الباقات",
          style: TextStyle(
            fontFamily: 'Norsal',
            color: Color(0xFF030712),
            fontSize: 20,
            fontWeight: FontWeight.w600,
            letterSpacing: -0.1,
            height: 1,
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 20),
            child: Center(
              child: GestureDetector(
                onTap: () => Navigator.pop(context),
                child: Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border:
                        Border.all(color: const Color(0xFFF3F3F3), width: 1),
                  ),
                  child: const Padding(
                    padding: EdgeInsets.only(left: 4),
                    child: Icon(Icons.arrow_forward_ios,
                        color: Colors.black, size: 16),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                child: Directionality(
                  textDirection: TextDirection.rtl,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Center(
                        child: RichText(
                          textAlign: TextAlign.center,
                          text: const TextSpan(
                            style: TextStyle(
                              fontFamily: 'Norsal',
                              fontSize: 27,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFF030712),
                              letterSpacing: -0.1,
                            ),
                            children: [
                              TextSpan(text: "اختار "),
                              TextSpan(
                                  text: "باقتك ",
                                  style: TextStyle(color: Color(0xFF26A9E0))),
                              TextSpan(text: "وابدأ "),
                              TextSpan(
                                  text: "المشوار",
                                  style: TextStyle(color: Color(0xFF26A9E0))),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 24),
                      Container(
                        width: double.infinity,
                        height: 54,
                        padding: const EdgeInsets.all(6),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(2500),
                          border: Border.all(color: const Color(0xFFF3F3F3)),
                        ),
                        child: Row(
                          children: [
                            _buildTabButton("رحلة واحدة", 0),
                            _buildTabButton("رحلة جماعية", 1),
                            _buildTabButton("الباقات", 2),
                          ],
                        ),
                      ),
                      const SizedBox(height: 32),
                      _buildSelectedPackagesList(),
                    ],
                  ),
                ),
              ),
            ),
            Container(
              padding: const EdgeInsets.all(20),
              decoration: const BoxDecoration(color: Colors.white),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFCFCFC),
                      borderRadius: BorderRadius.circular(26),
                    ),
                    child: Directionality(
                      textDirection: TextDirection.rtl,
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Text(
                            "صالحة لمدة مشوار واحد",
                            style: TextStyle(
                                fontFamily: 'Norsal',
                                color: Color(0xFF8286AB),
                                fontSize: 12),
                          ),
                          const SizedBox(width: 6),
                          Image.asset('assets/images/circle_scooter.png',
                              width: 14,
                              height: 14,
                              color: const Color(0xFF8286AB)),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    height: 56,
                    child: ElevatedButton(
                      onPressed: () =>
                          print("شراء الباقة: $selectedPackageIndex"),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF26A9E0),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30)),
                        elevation: 0,
                      ),
                      child: const Text(
                        "اشترى الأن",
                        style: TextStyle(
                            fontFamily: 'Norsal',
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.white),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSelectedPackagesList() {
    if (selectedTabIndex == 0 || selectedTabIndex == 1) {
      return Column(
        children: [
          _buildPackageCard(
              index: 0,
              title: "باقة السريع",
              duration: "15 دقيقة",
              price: "10"),
          const SizedBox(height: 16),
          _buildPackageCard(
              index: 1,
              title: "باقة التوفير",
              duration: "15 دقيقة",
              price: "18",
              discount: "وفر 10%",
              isPopular: true),
          const SizedBox(height: 16),
          _buildPackageCard(
              index: 2,
              title: "باقة المحترفين",
              duration: "60 دقيقة",
              price: "30"),
        ],
      );
    } else {
      return const Center(
          child: Padding(
              padding: EdgeInsets.all(40),
              child: Text("لا توجد باقات حالياً",
                  style: TextStyle(fontFamily: 'Norsal', color: Colors.grey))));
    }
  }

  Widget _buildTabButton(String title, int index) {
    bool isSelected = selectedTabIndex == index;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => selectedTabIndex = index),
        child: Container(
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: isSelected ? Colors.white : Colors.transparent,
            borderRadius: BorderRadius.circular(2500),
            border:
                isSelected ? Border.all(color: const Color(0xFF26A9E0)) : null,
          ),
          child: Text(
            title,
            style: TextStyle(
              fontFamily: 'Norsal',
              fontSize: 13,
              fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
              color: isSelected
                  ? const Color(0xFF26A9E0)
                  : const Color(0xFF8286AB),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildPackageCard(
      {required int index,
      required String title,
      required String duration,
      required String price,
      String? discount,
      bool isPopular = false}) {
    bool isActive = selectedPackageIndex == index;
    return Stack(
      clipBehavior: Clip.none,
      children: [
        GestureDetector(
          onTap: () => setState(() => selectedPackageIndex = index),
          child: Container(
            height: 76,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            decoration: BoxDecoration(
              color: isActive ? const Color(0xFFF0FBFF) : Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                  color: isActive
                      ? const Color(0xFF26A9E0)
                      : const Color(0xFFF3F3F3)),
            ),
            child: Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: const BoxDecoration(
                      color: Color(0xFFF9F9F9), shape: BoxShape.circle),
                  child: ClipOval(
                      child: Image.asset('assets/images/circle_scooter.png',
                          fit: BoxFit.contain)),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(title,
                          style: const TextStyle(
                              fontFamily: 'Norsal',
                              fontWeight: FontWeight.w600,
                              fontSize: 15,
                              color: Color(0xFF030712))),
                      Row(children: [
                        const Icon(Icons.access_time,
                            size: 12, color: Color(0xFF8286AB)),
                        const SizedBox(width: 4),
                        Text(duration,
                            style: const TextStyle(
                                fontFamily: 'Norsal',
                                color: Color(0xFF8286AB),
                                fontSize: 11)),
                      ]),
                    ],
                  ),
                ),
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(price,
                            style: const TextStyle(
                                fontFamily: 'Norsal',
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                                height: 1,
                                color: Color(0xFF030712))),
                        const SizedBox(width: 4),
                        Padding(
                          padding: const EdgeInsets.only(bottom: 4),
                          child: Image.asset(
                              'assets/images/saudi_riyal_symbol.png',
                              width: 14,
                              height: 14,
                              fit: BoxFit.contain,
                              color: const Color(0xFF474747)),
                        ),
                        const SizedBox(width: 2),
                        const Padding(
                            padding: EdgeInsets.only(bottom: 2),
                            child: Text(" / ساعة",
                                style: TextStyle(
                                    fontFamily: 'Norsal',
                                    fontSize: 10,
                                    color: Color(0xFF8286AB)))),
                      ],
                    ),
                    if (discount != null)
                      Text(discount,
                          style: const TextStyle(
                              fontFamily: 'Norsal',
                              color: Color(0xFF22C55E),
                              fontSize: 9,
                              fontWeight: FontWeight.bold)),
                  ],
                ),
                const SizedBox(width: 16),
                Icon(
                    isActive
                        ? Icons.radio_button_checked
                        : Icons.radio_button_off,
                    color: isActive
                        ? const Color(0xFF26A9E0)
                        : const Color(0xFFE3E3E3),
                    size: 20),
              ],
            ),
          ),
        ),
        if (isPopular)
          Positioned(
            top: -10,
            right: 16,
            child: Container(
              width: 62,
              height: 23,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                  color: const Color(0xFF26A9E0),
                  borderRadius: BorderRadius.circular(16)),
              child: const Text("الأكثر طلبا 🔥",
                  style: TextStyle(
                      fontFamily: 'Norsal',
                      color: Colors.white,
                      fontSize: 8,
                      fontWeight: FontWeight.bold)),
            ),
          ),
      ],
    );
  }
}
