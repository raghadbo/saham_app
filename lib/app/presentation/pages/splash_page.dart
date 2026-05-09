import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'onboarding_page.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  late final PageController _controller;
  int _currentIndex = 0;
  Timer? _timer;

  static const Duration _scrollDuration = Duration(milliseconds: 800);
  static const Duration _pageDuration = Duration(seconds: 1);

  @override
  void initState() {
    super.initState();
    _controller = PageController();
    _startAutoScroll();
  }

  @override
  void dispose() {
    _timer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  void _startAutoScroll() {
    _timer = Timer.periodic(_pageDuration, (timer) {
      if (_currentIndex < 2) {
        _currentIndex++;
        _controller.animateToPage(
          _currentIndex,
          duration: _scrollDuration,
          curve: Curves.easeInOut,
        );
      } else if (_currentIndex == 2) {
        _currentIndex++;
      } else {
        timer.cancel();
        _navigateToOnboarding();
      }
    });
  }

  void _navigateToOnboarding() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const OnboardingPage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    bool isDarkPage = _currentIndex == 0 || _currentIndex == 2;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness:
            isDarkPage ? Brightness.light : Brightness.dark,
        statusBarBrightness: isDarkPage ? Brightness.dark : Brightness.light,
      ),
      child: Scaffold(
        backgroundColor: const Color(0xFFF3FBFF),
        body: PageView(
          controller: _controller,
          physics: const NeverScrollableScrollPhysics(),
          onPageChanged: (index) {
            if (index <= 2) {
              setState(() => _currentIndex = index);
            }
          },
          children: const [
            _FullImageWithLogoPage(
              backgroundImage: 'assets/images/splashscooter_01.png',
              logoImage: 'assets/images/splashlogo_01.png',
            ),
            _SecondPage(),
            _FullImageWithLogoPage(
              backgroundImage: 'assets/images/splashscooter_03.png',
              logoImage: 'assets/images/splashlogo_01.png',
            ),
          ],
        ),
      ),
    );
  }
}

class _FullImageWithLogoPage extends StatelessWidget {
  final String backgroundImage;
  final String logoImage;

  const _FullImageWithLogoPage({
    required this.backgroundImage,
    required this.logoImage,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        Image.asset(
          backgroundImage,
          fit: BoxFit.cover,
          width: double.infinity,
          height: double.infinity,
        ),
        SafeArea(
          child: Align(
            alignment: Alignment.topCenter,
            child: Padding(
              padding: const EdgeInsets.only(top: 40.0),
              child: Image.asset(
                logoImage,
                width: 90,
                height: 125,
                fit: BoxFit.contain,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _SecondPage extends StatelessWidget {
  const _SecondPage();

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        Align(
          alignment: Alignment.topCenter,
          child: Container(
            height: 300,
            width: double.infinity,
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/images/backgroundsplash_02.png'),
                fit: BoxFit.cover,
                alignment: Alignment.topCenter,
              ),
            ),
          ),
        ),
        Align(
          alignment: Alignment.bottomCenter,
          child: Image.asset(
            'assets/images/citysplash_02.png',
            width: double.infinity,
            height: 215,
            fit: BoxFit.contain,
            alignment: Alignment.bottomCenter,
          ),
        ),
        Positioned(
          left: -8,
          top: 200,
          child: Image.asset(
            'assets/images/scootersplash_02.png',
            width: 363,
            height: 480,
            fit: BoxFit.contain,
          ),
        ),
        SafeArea(
          child: Align(
            alignment: Alignment.topCenter,
            child: Padding(
              padding: const EdgeInsets.only(top: 49.0),
              child: Image.asset(
                'assets/images/splashlogo_02.png',
                width: 90,
                height: 125,
                fit: BoxFit.contain,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
