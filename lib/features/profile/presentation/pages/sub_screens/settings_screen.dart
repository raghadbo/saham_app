import 'dart:ui';
import 'package:flutter/material.dart';

import 'privacy_policy_screen.dart';
import 'delete_account_screen.dart';
import 'common_questions_screen.dart';
import 'notifications_settings_screen.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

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
                const SizedBox(height: 24),
                const Divider(
                    height: 1, thickness: 1, color: Color(0xFFF2F2F2)),
                const SizedBox(height: 24),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF8F8F8),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Column(
                    children: [
                      _buildSettingsItem(
                        "سياسة الخصوصية",
                        "assets/images/privacy.png",
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const PrivacyPolicyScreen(),
                            ),
                          );
                        },
                      ),
                      _buildDivider(),
                      _buildSettingsItem(
                        "الإشعارات",
                        "assets/images/notification.png",
                        hasNotification: true,
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  const NotificationSettingsScreen(),
                            ),
                          );
                        },
                      ),
                      _buildDivider(),
                      _buildSettingsItem(
                        "اللغة",
                        "assets/images/language.png",
                        onTap: () {
                          _showLanguagePopup(context);
                        },
                      ),
                      _buildDivider(),
                      _buildSettingsItem(
                        "حذف الحساب",
                        "assets/images/delete_user.png",
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const DeleteAccountScreen(),
                            ),
                          );
                        },
                      ),
                      _buildDivider(),
                      _buildSettingsItem(
                        "الأسئلة الشائعة",
                        "assets/images/faq.png",
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  const CommonQuestionsScreen(),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                _buildLogoutItem(context),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDivider() {
    return const Divider(height: 1, thickness: 0.5, color: Color(0xFFEEEEEE));
  }

  Widget _buildSettingsItem(String title, String iconPath,
      {VoidCallback? onTap, bool hasNotification = false}) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: SizedBox(
        height: 56,
        child: Row(
          children: [
            Container(
              width: 32,
              height: 32,
              decoration: const BoxDecoration(
                  color: Colors.white, shape: BoxShape.circle),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Padding(
                    padding: const EdgeInsets.all(6),
                    child: Image.asset(iconPath,
                        color: const Color(0xFF58667E), fit: BoxFit.contain),
                  ),
                  if (hasNotification)
                    Positioned(
                      top: 6,
                      right: 6,
                      child: Container(
                        width: 8,
                        height: 8,
                        decoration: BoxDecoration(
                          color: Colors.red,
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.white, width: 1.5),
                        ),
                      ),
                    ),
                ],
              ),
            ),
            const SizedBox(width: 6),
            Expanded(
              child: Text(
                title,
                style: const TextStyle(
                    fontFamily: "Norsal",
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: Color(0xFF030712),
                    height: 20 / 12),
              ),
            ),
            Container(
              width: 24,
              height: 24,
              decoration: const BoxDecoration(
                  color: Colors.white, shape: BoxShape.circle),
              padding: const EdgeInsets.all(6),
              child: Image.asset("assets/images/arrow_left.png",
                  color: const Color(0xFFC4C4C4)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLogoutItem(BuildContext context) {
    return GestureDetector(
      onTap: () {
        _showLogoutPopup(context);
      },
      child: Container(
        height: 56,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        decoration: BoxDecoration(
          color: const Color(0xFFFFECEC),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          children: [
            Container(
              width: 32,
              height: 32,
              padding: const EdgeInsets.all(6),
              decoration: const BoxDecoration(
                  color: Color(0xFFFFCCCC), shape: BoxShape.circle),
              child: Image.asset("assets/images/logout.png",
                  color: const Color(0xFFFF0000), fit: BoxFit.contain),
            ),
            const SizedBox(width: 6),
            const Text(
              "تسجيل الخروج",
              style: TextStyle(
                  fontFamily: "Norsal",
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: Color(0xFFFF0000),
                  height: 20 / 12),
            ),
            const Spacer(),
            Container(
              width: 24,
              height: 24,
              decoration: const BoxDecoration(
                  color: Colors.white, shape: BoxShape.circle),
              padding: const EdgeInsets.all(6),
              child: Image.asset("assets/images/arrow_left.png",
                  color: const Color(0xFFC4C4C4)),
            ),
          ],
        ),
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
            "الإعدادات",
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
                  border: Border.all(color: const Color(0xFFF2F2F2), width: 1)),
              child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Image.asset("assets/images/arrow_r.png")),
            ),
          ),
        ),
      ],
    );
  }

  void _showLanguagePopup(BuildContext context) {
    showDialog(
      context: context,
      barrierColor: Colors.black.withOpacity(0.2),
      builder: (context) {
        int selectedValue = 0;
        return StatefulBuilder(
          builder: (context, setState) {
            return Directionality(
              textDirection: TextDirection.rtl,
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 4, sigmaY: 4),
                child: Align(
                  alignment: Alignment.bottomCenter,
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 24, vertical: 16),
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      borderRadius:
                          BorderRadius.vertical(top: Radius.circular(30)),
                    ),
                    child: Material(
                      color: Colors.transparent,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                              width: 40,
                              height: 4,
                              decoration: BoxDecoration(
                                  color: Colors.grey[300],
                                  borderRadius: BorderRadius.circular(2))),
                          const SizedBox(height: 32),
                          _buildLanguageOption(
                              title: "اللغة العربية",
                              isSelected: selectedValue == 0,
                              onTap: () => setState(() => selectedValue = 0)),
                          const SizedBox(height: 16),
                          _buildLanguageOption(
                              title: "اللغة الإنجليزية",
                              isSelected: selectedValue == 1,
                              onTap: () => setState(() => selectedValue = 1)),
                          const SizedBox(height: 32),
                          SizedBox(
                            width: double.infinity,
                            height: 56,
                            child: ElevatedButton(
                              onPressed: () {
                                Navigator.pop(context);
                              },
                              style: ElevatedButton.styleFrom(
                                  backgroundColor: const Color(0xFF26A9E0),
                                  shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(30))),
                              child: const Text("اختيار اللغة",
                                  style: TextStyle(
                                      fontFamily: "Norsal",
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white)),
                            ),
                          ),
                          const SizedBox(height: 20),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildLanguageOption(
      {required String title,
      required bool isSelected,
      required VoidCallback onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 56,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFFF2FBFF) : Colors.white,
          borderRadius: BorderRadius.circular(30),
          border: Border.all(
              color: isSelected
                  ? const Color(0xFF26A9E0)
                  : const Color(0xFFF2F2F2),
              width: 1),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(title,
                style: TextStyle(
                    fontFamily: "Norsal",
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: isSelected
                        ? const Color(0xFF26A9E0)
                        : const Color(0xFF8286AB))),
            Container(
              width: 20,
              height: 20,
              decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                      color: isSelected
                          ? const Color(0xFF26A9E0)
                          : const Color(0xFFC4C4C4),
                      width: isSelected ? 6 : 1)),
            ),
          ],
        ),
      ),
    );
  }

  void _showLogoutPopup(BuildContext context) {
    showDialog(
      context: context,
      barrierColor: Colors.black.withOpacity(0.2),
      builder: (context) {
        return Directionality(
          textDirection: TextDirection.rtl,
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 4, sigmaY: 4),
            child: Align(
              alignment: Alignment.bottomCenter,
              child: Container(
                width: double.infinity,
                padding:
                    const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
                ),
                child: Material(
                  color: Colors.transparent,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                          width: 40,
                          height: 4,
                          decoration: BoxDecoration(
                              color: Colors.grey[300],
                              borderRadius: BorderRadius.circular(2))),
                      const SizedBox(height: 24),
                      Image.asset("assets/images/status_error.png",
                          width: 100, height: 100, fit: BoxFit.contain),
                      const SizedBox(height: 24),
                      const Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text("تسجيل الخروج",
                              style: TextStyle(
                                  fontFamily: "Norsal",
                                  fontSize: 24,
                                  fontWeight: FontWeight.w600,
                                  color: Color(0xFF212121))),
                          SizedBox(width: 8),
                          Text("🚫", style: TextStyle(fontSize: 24)),
                        ],
                      ),
                      const SizedBox(height: 12),
                      const Text("هل أنت متأكد من أنك تريد تسجيل الخروج؟",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                              fontFamily: "Norsal",
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              color: Color(0xFF8286AB))),
                      const SizedBox(height: 32),
                      SizedBox(
                        width: double.infinity,
                        height: 56,
                        child: ElevatedButton(
                          onPressed: () {},
                          style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFFE33D38),
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(30))),
                          child: const Text("تسجيل الخروج",
                              style: TextStyle(
                                  fontFamily: "Norsal",
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white)),
                        ),
                      ),
                      const SizedBox(height: 12),
                      SizedBox(
                        width: double.infinity,
                        height: 56,
                        child: TextButton(
                          onPressed: () => Navigator.pop(context),
                          style: TextButton.styleFrom(
                              backgroundColor: const Color(0xFFF2F2F2),
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(30))),
                          child: const Text("تراجع",
                              style: TextStyle(
                                  fontFamily: "Norsal",
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFFE33D38))),
                        ),
                      ),
                      const SizedBox(height: 20),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
