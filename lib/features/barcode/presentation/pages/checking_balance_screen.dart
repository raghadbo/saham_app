import 'package:flutter/material.dart';
import 'dart:ui';

import '../../../packages/presentation/pages/packages_screen.dart';

class CheckingBalanceScreen extends StatefulWidget {
  const CheckingBalanceScreen({super.key});

  @override
  State<CheckingBalanceScreen> createState() => _CheckingBalanceScreenState();
}

class _CheckingBalanceScreenState extends State<CheckingBalanceScreen> {
  bool _isCheckingDone = false;

  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) {
        setState(() => _isCheckingDone = true);
        _showInsufficientBalanceModal();
      }
    });
  }

  void _showInsufficientBalanceModal() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      isDismissible: false,
      enableDrag: false,
      builder: (context) {
        return const _InsufficientBalanceModal();
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          "تفاصيل الباقة",
          style: TextStyle(
              fontFamily: 'Norsal',
              color: Colors.black,
              fontSize: 18,
              fontWeight: FontWeight.bold),
        ),
        leading: const SizedBox(),
        actions: [
          IconButton(
            icon: const Icon(Icons.arrow_forward_ios,
                color: Colors.black, size: 20),
            onPressed: () => Navigator.pop(context),
          ),
        ],
      ),
      body: Stack(
        children: [
          Directionality(
            textDirection: TextDirection.rtl,
            child: SizedBox(
              width: double.infinity,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const SizedBox(height: 30),
                  Stack(
                    clipBehavior: Clip.none,
                    alignment: Alignment.bottomCenter,
                    children: [
                      Container(
                        width: 110,
                        height: 110,
                        decoration: BoxDecoration(
                          color: const Color(0xFFE2F0FC),
                          shape: BoxShape.circle,
                          border: Border.all(
                              color: const Color(0xFF26A9E0), width: 2),
                        ),
                        padding: const EdgeInsets.all(20),
                        child: Image.asset(
                            'assets/images/blue_scooter_big_img.png',
                            fit: BoxFit.contain),
                      ),
                      Positioned(
                        bottom: -12,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 16, vertical: 4),
                          decoration: BoxDecoration(
                            color: const Color(0xFF26A9E0),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: const Text(
                            "جاري التحقق...",
                            style: TextStyle(
                              fontFamily: 'Norsal',
                              color: Colors.white,
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 40),
                  const Text(
                    "لحظة واحدة فقط...",
                    style: TextStyle(
                      fontFamily: 'Norsal',
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF26A9E0),
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    "جاري الاتصال بالسكوتر والتأكد من جاهزيته لرحلتك",
                    style: TextStyle(
                      fontFamily: 'Norsal',
                      fontSize: 13,
                      color: Color(0xFF7E8495),
                    ),
                  ),
                  const SizedBox(height: 40),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Column(
                      children: [
                        _buildVerificationStep(
                          title: "الاتصال بالنظام",
                          state: StepState.completed,
                        ),
                        const SizedBox(height: 12),
                        _buildVerificationStep(
                          title: "حالة البطارية",
                          state: StepState.loading,
                        ),
                        const SizedBox(height: 12),
                        _buildVerificationStep(
                          title: "فتح القفل",
                          state: StepState.pending,
                        ),
                      ],
                    ),
                  )
                ],
              ),
            ),
          ),
          if (_isCheckingDone)
            Positioned.fill(
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 5.0, sigmaY: 5.0),
                child: Container(
                  color: Colors.white.withOpacity(0.4),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildVerificationStep(
      {required String title, required StepState state}) {
    Color iconBgColor;
    Widget iconWidget;
    Widget? trailingWidget;

    switch (state) {
      case StepState.completed:
        iconBgColor = const Color(0xFF27AE60);
        iconWidget = const Icon(Icons.check, color: Colors.white, size: 18);
        break;
      case StepState.loading:
        iconBgColor = const Color(0xFF26A9E0);
        iconWidget =
            const Icon(Icons.data_usage, color: Colors.white, size: 18);
        trailingWidget = Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
          decoration: BoxDecoration(
            color: const Color(0xFF26A9E0),
            borderRadius: BorderRadius.circular(20),
          ),
          child: const Text(
            "جاري التحقق...",
            style: TextStyle(
              fontFamily: 'Norsal',
              color: Colors.white,
              fontSize: 10,
              fontWeight: FontWeight.bold,
            ),
          ),
        );
        break;
      case StepState.pending:
        iconBgColor = const Color(0xFF26A9E0);
        iconWidget =
            const Icon(Icons.lock_outline, color: Colors.white, size: 16);
        break;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: const Color(0xFFFCFCFC),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFF0F0F0)),
      ),
      child: Row(
        children: [
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              color: iconBgColor,
              shape: BoxShape.circle,
            ),
            child: iconWidget,
          ),
          const SizedBox(width: 12),
          Text(
            title,
            style: const TextStyle(
              fontFamily: 'Norsal',
              fontSize: 15,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ),
          const Spacer(),
          if (trailingWidget != null) trailingWidget,
        ],
      ),
    );
  }
}

enum StepState { completed, loading, pending }

class _InsufficientBalanceModal extends StatelessWidget {
  const _InsufficientBalanceModal();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
      ),
      child: Directionality(
        textDirection: TextDirection.rtl,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            const SizedBox(height: 30),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "الرصيد ما يكفي",
                        style: TextStyle(
                          fontFamily: 'Norsal',
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        "عشان تبدأ الرحلة لازم يكون بمحفظتك 15 ريال على الأقل لتغطية التأمين",
                        style: TextStyle(
                          fontFamily: 'Norsal',
                          fontSize: 13,
                          color: Color(0xFF7E8495),
                          height: 1.5,
                        ),
                      ),
                      const SizedBox(height: 16),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: Colors.transparent,
                          border: Border.all(color: const Color(0xFFF2994A)),
                          borderRadius: BorderRadius.circular(30),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: const [
                            Icon(Icons.warning_amber_rounded,
                                color: Color(0xFFF2994A), size: 14),
                            SizedBox(width: 4),
                            Text(
                              "تنبيه",
                              style: TextStyle(
                                fontFamily: 'Norsal',
                                fontSize: 10,
                                color: Color(0xFFF2994A),
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 16),
                Container(
                  width: 50,
                  height: 50,
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFF5ED),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(
                    Icons.account_balance_wallet_outlined,
                    color: Color(0xFFF2994A),
                    size: 28,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 30),
            SizedBox(
              width: double.infinity,
              height: 54,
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
                  "أشحن المحفظة",
                  style: TextStyle(
                    fontFamily: 'Norsal',
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              height: 54,
              child: OutlinedButton(
                onPressed: () {
                  Navigator.pop(context);

                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => const PackagesScreen()),
                  );
                },
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: Color(0xFFEEEEEE)),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
                child: const Text(
                  "تصفح الباقات",
                  style: TextStyle(
                    fontFamily: 'Norsal',
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF7E8495),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
