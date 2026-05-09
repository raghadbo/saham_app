import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../features/authentication/presentation/pages/login_page.dart';

class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  final PageController _pageController = PageController();
  int _currentIndex = 0;

  // البيانات
  final List<Map<String, dynamic>> _onboardingData = [
    {
      "backgroundImage": "assets/images/background_onboarding.png",
      "image": "assets/images/onboarding_1.png",
      "title": "يومك يبدأ أسرع... مع سهم",
      "subtitle": "شغل التطبيق... وخذ أقرب سكوتر بثواني،\nبدون زحمة و انتظار.",
      "highlight": "سهم",
    },
    {
      "backgroundImage": "assets/images/background_onboarding.png",
      "image": "assets/images/onboarding_02.png",
      "title": "امسح الباركود... وانطلق",
      "subtitle": "افتح الكاميرا و امسح الباركود... والسكوتر\nيشتغل فوراً",
      "highlight": "الباركود",
    },
    {
      "backgroundImage": "assets/images/background_onboarding.png",
      "image": "assets/images/onboarding_03.png",
      "title": "وفّر نص مشاويرك",
      "subtitle": "مشوار 15 ريال بالسيارة؟ مع سهم... أقل\nمن النص!",
      "highlight": "مشاويرك",
    },
  ];

  final Color _backgroundColor = const Color(0xFFF3FBFF);

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
      ),
      child: Scaffold(
        backgroundColor: _backgroundColor,
        body: Column(
          children: [
            Expanded(
              flex: 3,
              child: PageView.builder(
                controller: _pageController,
                itemCount: _onboardingData.length,
                onPageChanged: (index) {
                  setState(() {
                    _currentIndex = index;
                  });
                },
                itemBuilder: (context, index) {
                  return _buildImagePage(
                    backgroundImage: _onboardingData[index]['backgroundImage']!,
                    mainImage: _onboardingData[index]['image']!,
                  );
                },
              ),
            ),
            Container(
              width: double.infinity,
              color: _backgroundColor,
              child: SafeArea(
                top: false,
                child: Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: List.generate(
                          _onboardingData.length,
                          (index) => _buildIndicator(index),
                        ),
                      ),
                      const SizedBox(height: 24),
                      _buildTextContent(
                        title: _onboardingData[_currentIndex]['title']!,
                        subtitle: _onboardingData[_currentIndex]['subtitle']!,
                        highlight: _onboardingData[_currentIndex]['highlight']!,
                      ),
                      const SizedBox(height: 32),
                      _buildButtons(),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildImagePage({
    required String backgroundImage,
    required String mainImage,
  }) {
    return Stack(
      alignment: Alignment.bottomCenter,
      fit: StackFit.expand,
      children: [
        Image.asset(
          backgroundImage,
          fit: BoxFit.cover,
          alignment: Alignment.topCenter,
        ),
        Positioned(
          bottom: 0,
          left: 0,
          right: 0,
          top: 60,
          child: Image.asset(
            mainImage,
            fit: BoxFit.contain,
            alignment: Alignment.bottomCenter,
          ),
        ),
        Positioned(
          bottom: 0,
          left: 0,
          right: 0,
          height: 150,
          child: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                stops: const [0.0, 1.0],
                colors: [
                  _backgroundColor.withOpacity(0.0),
                  _backgroundColor,
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildTextContent({
    required String title,
    required String subtitle,
    required String highlight,
  }) {
    List<String> titleParts = title.split(highlight);
    String part1 = titleParts.isNotEmpty ? titleParts[0] : "";
    String part2 = titleParts.length > 1 ? titleParts[1] : "";

    return Column(
      children: [
        RichText(
          textAlign: TextAlign.center,
          textDirection: TextDirection.rtl,
          text: TextSpan(
            style: const TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.bold,
              color: Colors.black,
              fontFamily: 'Norsal',
              height: 1.2,
            ),
            children: [
              TextSpan(text: part1),
              TextSpan(
                text: highlight,
                style: const TextStyle(color: Color(0xFF26A9E0)),
              ),
              TextSpan(text: part2),
            ],
          ),
        ),
        const SizedBox(height: 12),
        Text(
          subtitle,
          textAlign: TextAlign.center,
          textDirection: TextDirection.rtl,
          style: const TextStyle(
            fontSize: 15,
            color: Color(0xFF757575),
            fontFamily: 'Norsal',
            height: 1.5,
          ),
        ),
      ],
    );
  }

  Widget _buildIndicator(int index) {
    bool isActive = _currentIndex == index;
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      margin: const EdgeInsets.symmetric(horizontal: 4),
      height: 6,
      width: isActive ? 28 : 8,
      decoration: BoxDecoration(
        color: isActive ? const Color(0xFF26A9E0) : const Color(0xFFE0E0E0),
        borderRadius: BorderRadius.circular(4),
      ),
    );
  }

  Widget _buildButtons() {
    if (_currentIndex == _onboardingData.length - 1) {
      return SizedBox(
        width: double.infinity,
        height: 54,
        child: ElevatedButton(
          onPressed: _completeOnboarding,
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF26A9E0),
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(27),
            ),
          ),
          child: const Text(
            "ابدأ الآن",
            style: TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
              fontFamily: 'Norsal',
            ),
          ),
        ),
      );
    } else {
      return Row(
        children: [
          Expanded(
            child: SizedBox(
              height: 54,
              child: OutlinedButton(
                onPressed: _completeOnboarding,
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: Color(0xFF26A9E0), width: 1.5),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(27),
                  ),
                ),
                child: const Text(
                  "تخطي",
                  style: TextStyle(
                    color: Color(0xFF26A9E0),
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    fontFamily: 'Norsal',
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(width: 15),
          Expanded(
            flex: 2,
            child: SizedBox(
              height: 54,
              child: ElevatedButton(
                onPressed: () {
                  _pageController.nextPage(
                    duration: const Duration(milliseconds: 300),
                    curve: Curves.easeIn,
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF26A9E0),
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(27),
                  ),
                ),
                child: const Text(
                  "التالي",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    fontFamily: 'Norsal',
                  ),
                ),
              ),
            ),
          ),
        ],
      );
    }
  }

  void _completeOnboarding() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const LoginPage()),
    );
  }
}
