import 'package:flutter/material.dart';
import 'package:saham_app/features/home_map/presentation/widgets/map_ui_components.dart';

class BarcodeScannerScreen extends StatefulWidget {
  const BarcodeScannerScreen({super.key});

  @override
  State<BarcodeScannerScreen> createState() => _BarcodeScannerScreenState();
}

class _BarcodeScannerScreenState extends State<BarcodeScannerScreen> {
  bool isScanMode = true;
  bool isFlashOn = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9F9F9),
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
              child: Container(
                height: 52,
                width: 335,
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(2500),
                  border: Border.all(color: const Color(0xFFEEEEEE)),
                ),
                child: Directionality(
                  textDirection: TextDirection.rtl,
                  child: Row(
                    children: [
                      _buildTabButton(
                        title: "مسح الباركود",
                        isActive: isScanMode,
                        onTap: () => setState(() => isScanMode = true),
                      ),
                      const SizedBox(width: 12),
                      _buildTabButton(
                        title: "إدخال رقم IMEI يدوياً",
                        isActive: !isScanMode,
                        onTap: () => setState(() => isScanMode = false),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Expanded(
              child: isScanMode ? _buildCameraView() : _buildManualInputView(),
            ),
          ],
        ),
      ),
      bottomNavigationBar: MapUIComponents.buildBottomNavBar(activeIndex: -1),
    );
  }

  Widget _buildCameraView() {
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        color: Color(0xFF333333),
        borderRadius: BorderRadius.vertical(top: Radius.circular(26)),
      ),
      child: ClipRRect(
        borderRadius: const BorderRadius.vertical(top: Radius.circular(26)),
        child: Stack(
          alignment: Alignment.center,
          children: [
            Positioned.fill(
              child: Image.asset(
                'assets/images/barcode_image.png',
                fit: BoxFit.cover,
                color: Colors.black.withOpacity(0.5),
                colorBlendMode: BlendMode.darken,
              ),
            ),
            const Positioned(
              top: 40,
              child: Text(
                "وجه الكاميرا نحو الكود الموجود على المقود",
                style: TextStyle(
                  fontFamily: 'Norsal',
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            Positioned(
              top: 130,
              child: Container(
                width: 220,
                height: 220,
                decoration: BoxDecoration(
                  color: Colors.transparent,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: const Color(0xFF26A9E0),
                    width: 2,
                  ),
                ),
              ),
            ),
            Positioned(
              bottom: 125,
              child: GestureDetector(
                onTap: () => setState(() => isFlashOn = !isFlashOn),
                child: Container(
                  width: 105,
                  height: 40,
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.17),
                    borderRadius: BorderRadius.circular(2500),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text(
                        "شغل الفلاش",
                        style: TextStyle(
                            fontFamily: 'Norsal',
                            color: Colors.white,
                            fontSize: 11,
                            fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(width: 8),
                      Icon(
                        isFlashOn ? Icons.flashlight_on : Icons.flashlight_off,
                        color: Colors.white,
                        size: 16,
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Positioned(
              bottom: 45,
              child: SizedBox(
                width: 310,
                height: 56,
                child: ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF26A9E0),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                    elevation: 0,
                  ),
                  child: const Text(
                    "تأكيد",
                    style: TextStyle(
                        fontFamily: 'Norsal',
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.white),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildManualInputView() {
    return Container(
      width: double.infinity,
      color: Colors.white,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text(
            "رمز imei",
            style: TextStyle(
              fontFamily: 'Norsal',
              fontSize: 32,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ),
          const SizedBox(height: 12),
          const Text(
            "أدخل الرقم المكون من 5 أرقام الموجود\nأسفل الباركود",
            textAlign: TextAlign.center,
            style: TextStyle(
              fontFamily: 'Norsal',
              fontSize: 14,
              color: Color(0xFF7E8495),
              height: 1.5,
            ),
          ),
          const SizedBox(height: 40),
          Directionality(
            textDirection: TextDirection.ltr,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(5, (index) {
                return Container(
                  width: 56,
                  height: 56,
                  margin: const EdgeInsets.symmetric(horizontal: 6),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: const Color(0xFFEEEEEE),
                      width: 1.5,
                    ),
                  ),
                  alignment: Alignment.center,
                  child: const Text(
                    "-",
                    style: TextStyle(
                      fontSize: 24,
                      color: Color(0xFFBDBDBD),
                    ),
                  ),
                );
              }),
            ),
          ),
          const SizedBox(height: 50),
          SizedBox(
            width: 310,
            height: 56,
            child: ElevatedButton(
              onPressed: () {
                print("تم الضغط على تأكيد الإدخال اليدوي");
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF26A9E0),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
                elevation: 0,
              ),
              child: const Text(
                "تأكيد",
                style: TextStyle(
                  fontFamily: 'Norsal',
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
          ),
          const SizedBox(height: 40),
        ],
      ),
    );
  }

  Widget _buildTabButton(
      {required String title,
      required bool isActive,
      required VoidCallback onTap}) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: isActive ? const Color(0xFFE2F0FC) : Colors.transparent,
            borderRadius: BorderRadius.circular(2500),
          ),
          child: Text(
            title,
            style: TextStyle(
              fontFamily: 'Norsal',
              fontSize: 13,
              fontWeight: FontWeight.bold,
              color:
                  isActive ? const Color(0xFF26A9E0) : const Color(0xFF7E8495),
            ),
          ),
        ),
      ),
    );
  }
}
