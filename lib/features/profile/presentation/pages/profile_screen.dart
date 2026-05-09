import 'dart:ui';
import 'package:flutter/material.dart';

import 'package:saham_app/features/profile/presentation/pages/sub_screens/edit_profile_screen.dart';
import 'package:saham_app/features/profile/presentation/pages/sub_screens/how_to_stop_screen.dart';
import 'package:saham_app/features/profile/presentation/pages/sub_screens/important_instructions_screen.dart';
import 'package:saham_app/features/profile/presentation/pages/sub_screens/my_trips_screen.dart';
import 'package:saham_app/features/profile/presentation/pages/sub_screens/my_packages_screen.dart';
import 'package:saham_app/features/profile/presentation/pages/sub_screens/contact_us_screen.dart';
import 'package:saham_app/features/profile/presentation/pages/sub_screens/settings_screen.dart';
import 'package:saham_app/features/profile/presentation/pages/sub_screens/chat_screen.dart';
import 'package:saham_app/features/profile/presentation/pages/sub_screens/rate_app_screen.dart';
import 'package:saham_app/features/profile/presentation/pages/sub_screens/about_app_screen.dart';
import 'package:saham_app/features/profile/presentation/pages/sub_screens/how_to_ride_screen.dart';

import '../widgets/profile_header_card.dart';
import '../widgets/profile_stats_row.dart';
import '../widgets/profile_menu_group.dart';
import '../widgets/profile_menu_item_data.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  Future<void> _showSafetyGuideBottomSheet(BuildContext context) async {
    await showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      barrierColor: Colors.transparent,
      builder: (context) => Stack(
        children: [
          Positioned.fill(
            child: GestureDetector(
              onTap: () => Navigator.pop(context),
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
                child: Container(
                  color: Colors.black.withOpacity(0.3),
                ),
              ),
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: _SafetyGuideSheet(
              onReopenSheet: () => _showSafetyGuideBottomSheet(context),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    const String mockName = "حمزة عبدالمطلب";
    const String mockPhone = "+966555555555";
    const String mockLocation = "ممشى الغدير، الرياض";
    const String mockImage = "assets/images/profile_photo.png";
    const String mockTrips = "12";
    const String mockDistance = "150";

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: const Color(0xFFF5F5F5),
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const ProfileHeaderCard(
                  name: mockName,
                  phoneNumber: mockPhone,
                  location: mockLocation,
                  imageUrl: mockImage,
                ),
                const SizedBox(height: 16),
                const ProfileStatsRow(
                  tripsCount: mockTrips,
                  totalDistance: mockDistance,
                ),
                const SizedBox(height: 24),
                ProfileMenuGroup(
                  title: "الملف الشخصي",
                  items: [
                    ProfileMenuItemData(
                      "تعديل الملف الشخصي",
                      "assets/images/edit_profile_icon.png",
                      onTap: () {
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) =>
                                    const EditProfileScreen()));
                      },
                    ),
                    ProfileMenuItemData(
                      "رحلاتي",
                      "assets/images/scooter_menu.png",
                      onTap: () {
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => const MyTripsScreen()));
                      },
                    ),
                    ProfileMenuItemData(
                      "باقاتي",
                      "assets/images/box.png",
                      onTap: () {
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => const PackagesScreen()));
                      },
                    ),
                    const ProfileMenuItemData(
                      "طرق الدفع",
                      "assets/images/wallet.png",
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                ProfileMenuGroup(
                  title: "الأمان والمساعدة",
                  items: [
                    ProfileMenuItemData(
                      "طريقة الاستخدام والسلامة",
                      "assets/images/safety.png",
                      onTap: () {
                        _showSafetyGuideBottomSheet(context);
                      },
                    ),
                    ProfileMenuItemData(
                      "تواصل معنا",
                      "assets/images/call.png",
                      onTap: () {
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => const ContactUsScreen()));
                      },
                    ),
                    ProfileMenuItemData(
                      "الإعدادات",
                      "assets/images/settings.png",
                      onTap: () {
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => const SettingsScreen()));
                      },
                    ),
                    ProfileMenuItemData(
                      "الدعم الفني",
                      "assets/images/headset.png",
                      onTap: () {
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => const ChatScreen()));
                      },
                    ),
                    ProfileMenuItemData(
                      "عن التطبيق",
                      "assets/images/info_saham.png",
                      onTap: () {
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => const AboutAppScreen()));
                      },
                    ),
                    ProfileMenuItemData(
                      "تقييم التطبيق",
                      "assets/images/app_rating.png",
                      onTap: () {
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => const RateAppScreen()));
                      },
                    ),
                  ],
                ),
                const SizedBox(height: 30),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _SafetyGuideSheet extends StatelessWidget {
  final VoidCallback? onReopenSheet;

  const _SafetyGuideSheet({this.onReopenSheet});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 40,
              height: 4,
              margin: const EdgeInsets.only(bottom: 24),
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const Text(
              "طريقة الاستخدام والسلامة",
              style: TextStyle(
                fontFamily: 'Norsal',
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: Colors.black,
              ),
            ),
            const SizedBox(height: 24),
            _buildGuideItem(
              context: context,
              text: "كيفية القيادة؟",
              textColor: const Color(0xFF26A9E0),
              bgColor: const Color(0xFFEBF9FF),
              imageAsset: "assets/images/frame_1.png",
              targetScreen: const HowToRideScreen(),
            ),
            const SizedBox(height: 16),
            _buildGuideItem(
              context: context,
              text: "كيفية التوقف؟",
              textColor: const Color(0xFFF2C94C),
              bgColor: const Color(0xFFFFF9EB),
              imageAsset: "assets/images/frame_1.png",
              targetScreen: const HowToStopScreen(),
            ),
            const SizedBox(height: 16),
            _buildGuideItem(
              context: context,
              text: "تعليمات هامة",
              textColor: const Color(0xFFEB5757),
              bgColor: const Color(0xFFFFF0F1),
              imageAsset: "assets/images/frame_3.png",
              targetScreen: const ImportantInstructionsScreen(),
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  Widget _buildGuideItem({
    required BuildContext context,
    required String text,
    required Color textColor,
    required Color bgColor,
    required String imageAsset,
    required Widget? targetScreen,
  }) {
    return GestureDetector(
      onTap: () async {
        if (targetScreen != null) {
          Navigator.pop(context);

          await Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => targetScreen),
          );

          if (onReopenSheet != null) {
            onReopenSheet!();
          }
        }
      },
      child: Container(
        height: 80,
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          children: [
            Container(
              width: 56,
              height: 56,
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Image.asset(
                imageAsset,
                fit: BoxFit.contain,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Text(
                text,
                style: TextStyle(
                  fontFamily: 'Norsal',
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: textColor,
                ),
              ),
            ),
            Container(
              width: 32,
              height: 32,
              decoration: const BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
              ),
              child: Directionality(
                textDirection: TextDirection.rtl,
                child: Icon(
                  Icons.arrow_forward_ios,
                  size: 14,
                  color: textColor.withOpacity(0.5),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
