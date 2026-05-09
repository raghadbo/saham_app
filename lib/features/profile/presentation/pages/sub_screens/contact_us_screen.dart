import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'send_complaint_screen.dart';
import 'chat_screen.dart';

class ContactUsScreen extends StatelessWidget {
  const ContactUsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              children: [
                _buildHeader(context),
                const SizedBox(height: 30),
                RichText(
                  textAlign: TextAlign.center,
                  text: const TextSpan(
                    style: TextStyle(
                      fontFamily: "Norsal",
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                    children: [
                      TextSpan(text: "هل لديك شكوى؟ فريق "),
                      TextSpan(
                        text: "سهم",
                        style: TextStyle(color: Color(0xFF26A9E0)),
                      ),
                      TextSpan(text: " جاهز لمساعدتك!"),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: const Color(0xFFF5F5F5)),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.03),
                        blurRadius: 15,
                        offset: const Offset(0, 5),
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const SendComplaintScreen(),
                            ),
                          );
                        },
                        child: _buildContactRow(
                          title: "إرسال شكوى او استفسار",
                          iconAsset: "assets/images/complaint.png",
                          color: const Color(0xFF26A9E0),
                          bgColor: const Color(0xFFEFF9FD),
                        ),
                      ),
                      const SizedBox(height: 16),
                      GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const ChatScreen(),
                            ),
                          );
                        },
                        child: _buildContactRow(
                          title: "التواصل مباشرة",
                          iconAsset: "assets/images/callwithus.png",
                          color: const Color(0xFFFBC02D),
                          bgColor: const Color(0xFFFFFBF0),
                        ),
                      ),
                      const SizedBox(height: 16),
                      _buildContactRow(
                        title: "عبر الواتساب",
                        iconAsset: "assets/images/whatsapp.png",
                        color: const Color(0xFF4CAF50),
                        bgColor: const Color(0xFFF0FDF4),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 40),
                RichText(
                  textAlign: TextAlign.center,
                  text: const TextSpan(
                    style: TextStyle(
                      fontFamily: "Norsal",
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                    children: [
                      TextSpan(text: "تابعنا على "),
                      TextSpan(
                        text: "مواقع التواصل الاجتماعي!",
                        style: TextStyle(color: Color(0xFF26A9E0)),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                Row(
                  children: [
                    Expanded(
                      child: _buildSocialCard(
                        name: "انستجرام",
                        iconAsset: "assets/images/instagram.png",
                        bgColor: const Color(0xFFFDF4FF),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _buildSocialCard(
                        name: "فيسبوك",
                        iconAsset: "assets/images/facebook.png",
                        bgColor: const Color(0xFFEFF6FF),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                _buildSocialCard(
                  name: "يوتيوب",
                  iconAsset: "assets/images/youtube.png",
                  bgColor: const Color(0xFFFFF0F0),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: _buildSocialCard(
                        name: "اكس",
                        iconAsset: "assets/images/x.png",
                        bgColor: const Color(0xFFF9FAFB),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _buildSocialCard(
                        name: "تيك توك",
                        iconAsset: "assets/images/tiktok.png",
                        bgColor: const Color(0xFFFFF0F5),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 40),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 24, left: 16, right: 16),
      child: Stack(
        alignment: Alignment.center,
        children: [
          const SizedBox(
            width: double.infinity,
            child: Text(
              "تواصل معنا",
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
                  border: Border.all(color: const Color(0xFFF2F2F2), width: 1),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Image.asset("assets/images/arrow_r.png"),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContactRow({
    required String title,
    required String iconAsset,
    required Color color,
    required Color bgColor,
  }) {
    return Container(
      height: 60,
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(30),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            margin: const EdgeInsets.all(4),
            child: Image.asset(
              iconAsset,
              fit: BoxFit.contain,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              title,
              style: const TextStyle(
                fontFamily: "Norsal",
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 16),
            child: Icon(Icons.arrow_back_ios_new,
                size: 14, color: color.withOpacity(0.5)),
          ),
        ],
      ),
    );
  }

  Widget _buildSocialCard({
    required String name,
    required String iconAsset,
    required Color bgColor,
  }) {
    return Container(
      height: 116.5,
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(
            iconAsset,
            width: 28,
            height: 28,
            fit: BoxFit.contain,
          ),
          const SizedBox(width: 8),
          Text(
            name,
            style: const TextStyle(
              fontFamily: "Norsal",
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
        ],
      ),
    );
  }
}
