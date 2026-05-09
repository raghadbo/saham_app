import 'package:flutter/material.dart';
import 'package:saham_app/features/profile/presentation/pages/sub_screens/reason_for_leaving_screen.dart';

class DeleteAccountScreen extends StatelessWidget {
  const DeleteAccountScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child: Column(
            children: [
              const SizedBox(height: 24),
              _buildHeader(context),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Column(
                    children: [
                      const SizedBox(height: 40),
                      const Text(
                        "خسارة نشوفك تروح",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontFamily: "Norsal",
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF005273),
                        ),
                      ),
                      const SizedBox(height: 12),
                      const Text(
                        "إذا حذفت حسابك الحين، راح تخسر الأشياء هذي للأبد وما تقدر ترجعها",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontFamily: "Norsal",
                          fontSize: 14,
                          color: Color(0xFF8286AB),
                          height: 1.5,
                        ),
                      ),
                      const SizedBox(height: 40),
                      Column(
                        children: [
                          _buildWarningItem(
                            iconPath: "assets/images/the_wallet.png",
                            title: "رصيد المحفظة",
                            subtitle:
                                "أي رصيد متبقي في محفظتك بيروح عليك نهائياً",
                          ),
                          _buildDivider(),
                          _buildWarningItem(
                            iconPath: "assets/images/history.png",
                            title: "سجل الرحلات",
                            subtitle:
                                "لن تتمكن من الوصول لتاريخ رحلاتك أو الفواتير السابقة",
                          ),
                          _buildDivider(),
                          _buildWarningItem(
                            iconPath: "assets/images/award.png",
                            title: "نقاط الولاء",
                            subtitle: "ستخسر جميع النقاط والمكافآت المكتسبة",
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    SizedBox(
                      width: double.infinity,
                      height: 56,
                      child: ElevatedButton(
                        onPressed: () => Navigator.pop(context),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF26A9E0),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                          elevation: 0,
                        ),
                        child: const Text(
                          "لا، خلني موجود",
                          style: TextStyle(
                            fontFamily: "Norsal",
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    SizedBox(
                      width: double.infinity,
                      height: 56,
                      child: TextButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  const ReasonForLeavingScreen(),
                            ),
                          );
                        },
                        style: TextButton.styleFrom(
                          backgroundColor: const Color(0xFFFFE5E5),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                        ),
                        child: const Text(
                          "نعم متابعة الحذف",
                          style: TextStyle(
                            fontFamily: "Norsal",
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFFFF5252),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Stack(
        alignment: Alignment.center,
        children: [
          const SizedBox(
            width: double.infinity,
            child: Text(
              "حذف الحساب",
              textAlign: TextAlign.center,
              style: TextStyle(
                  fontFamily: "Norsal",
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF030712)),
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
                    border:
                        Border.all(color: const Color(0xFFF2F2F2), width: 1)),
                child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Image.asset("assets/images/arrow_r.png")),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildWarningItem({
    required String iconPath,
    required String title,
    required String subtitle,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            padding: const EdgeInsets.all(10),
            decoration: const BoxDecoration(
              color: Color(0xFF26A9E0),
              shape: BoxShape.circle,
            ),
            child: Image.asset(
              iconPath,
              color: Colors.white,
              fit: BoxFit.contain,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontFamily: "Norsal",
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF212121),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: const TextStyle(
                    fontFamily: "Norsal",
                    fontSize: 9,
                    color: Color(0xFF8286AB),
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDivider() {
    return const Divider(
      height: 1,
      thickness: 0.5,
      color: Color(0xFFEEEEEE),
    );
  }
}
