import 'package:flutter/material.dart';

class PackagesScreen extends StatelessWidget {
  const PackagesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
            child: Column(
              children: [
                _buildHeader(context),
                const SizedBox(height: 32),
                _buildPackageCard(
                  title: "اشتراك أسبوعي",
                  price: "12",
                  features: [
                    "فتح القفل مجانا",
                    "خصم 5% على الرحلات",
                  ],
                ),
                const SizedBox(height: 16),
                _buildPackageCard(
                  title: "اشتراك شهري",
                  price: "45",
                  features: [
                    "فتح القفل مجانا",
                    "خصم 10% على الرحلات",
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildPackageCard({
    required String title,
    required String price,
    required List<String> features,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: const Color(0xFFF2F2F2),
          width: 0.5,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.02),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 40, //
                    height: 40, //
                    padding: const EdgeInsets.all(10), //
                    decoration: BoxDecoration(
                      color: const Color(0xFFFBFBFB), // Fill
                      shape: BoxShape.circle, // دائرة
                      border: Border.all(
                        color: const Color(0xFFF5F5F5), // Stroke
                        width: 1,
                      ),
                    ),
                    child: Image.asset(
                      "assets/images/package_icon.png",
                      fit: BoxFit.contain,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Text(
                    title,
                    style: const TextStyle(
                      fontFamily: "Norsal",
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF111111),
                    ),
                  ),
                ],
              ),
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    price,
                    style: const TextStyle(
                      fontFamily: "Norsal",
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF26A9E0),
                      height: 1.0,
                    ),
                  ),
                  const SizedBox(width: 4),
                  Padding(
                    padding: const EdgeInsets.only(bottom: 5),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Image.asset(
                          "assets/images/saudi_riyal_symbol.png",
                          height: 14,
                          fit: BoxFit.contain,
                        ),
                        const SizedBox(width: 2),
                        const Text(
                          "/أسبوع",
                          style: TextStyle(
                            fontFamily: "Norsal",
                            fontSize: 10,
                            fontWeight: FontWeight.w500,
                            color: Color(0xFF8286AB),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 12),
          ...features.map((feature) => Padding(
                padding: const EdgeInsets.only(bottom: 11),
                child: Row(
                  children: [
                    Container(
                      width: 16,
                      height: 16,
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: Color(0xFF26A9E0),
                      ),
                      child: const Icon(
                        Icons.check,
                        size: 10,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      feature,
                      style: const TextStyle(
                        fontFamily: "Norsal",
                        fontSize: 11,
                        fontWeight: FontWeight.w500,
                        color: Color(0xFF8286AB),
                      ),
                    ),
                  ],
                ),
              )),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            height: 44,
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF26A9E0),
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
              child: const Text(
                "تجديد الاشتراك",
                style: TextStyle(
                  fontFamily: "Norsal",
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        const SizedBox(
          width: double.infinity,
          child: Text(
            "باقاتي",
            textAlign: TextAlign.center,
            style: TextStyle(
              fontFamily: "Norsal",
              fontSize: 20,
              fontWeight: FontWeight.w600,
              color: Color(0xFF030712),
            ),
          ),
        ),
        Positioned(
          right: 0,
          child: GestureDetector(
            onTap: () => Navigator.pop(context),
            child: Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: const Color(0xFFF2F2F2),
                  width: 1,
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Image.asset("assets/images/arrow_r.png"),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
