import 'dart:async';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:confetti/confetti.dart';

import 'package:saham_app/features/profile/presentation/pages/main_screen.dart';

enum AuthFlow { login, register }

class OtpScreen extends StatefulWidget {
  final String phoneNumber;
  final AuthFlow flow;

  const OtpScreen({
    super.key,
    required this.phoneNumber,
    required this.flow,
  });

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  Future<bool> verifyOtpFake(String otp) async {
    await Future.delayed(const Duration(seconds: 2));
    return otp != "0000";
  }

  late final List<TextEditingController> _controllers;
  late final List<FocusNode> _focusNodes;
  late final ConfettiController _confettiController;

  Timer? _timer;
  int _seconds = 55;

  bool isLoading = false;
  bool isError = false;
  bool isSuccess = false;
  String? errorMessage;

  static const Color primaryColor = Color(0xFF2996CC);
  static const Color backgroundColor = Color(0xFF22A4E2);
  static const Color errorColor = Color(0xFFFF0000);
  static const String fontFamily = 'Norsal';

  String get imagePath {
    switch (widget.flow) {
      case AuthFlow.login:
        return 'assets/images/login_image.png';
      case AuthFlow.register:
        return 'assets/images/otp_image.png';
    }
  }

  @override
  void initState() {
    super.initState();
    _controllers = List.generate(4, (_) => TextEditingController());
    _focusNodes = List.generate(4, (_) => FocusNode());
    _confettiController =
        ConfettiController(duration: const Duration(seconds: 3));
    _startTimer();
  }

  @override
  void dispose() {
    _timer?.cancel();
    _confettiController.dispose();
    for (final c in _controllers) c.dispose();
    for (final f in _focusNodes) f.dispose();
    super.dispose();
  }

  void _startTimer() {
    _timer?.cancel();
    setState(() => _seconds = 55);
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_seconds == 0) {
        setState(() {
          timer.cancel();
        });
      } else {
        setState(() => _seconds--);
      }
    });
  }

  Future<void> _handleLogin() async {
    if (isLoading) return;

    final otpCode = _controllers.map((e) => e.text).join();
    if (otpCode.length != 4) return;

    setState(() {
      isLoading = true;
      isError = false;
      errorMessage = null;
    });

    final success = await verifyOtpFake(otpCode);
    if (!mounted) return;

    setState(() => isLoading = false);

    if (success) {
      _timer?.cancel();
      setState(() {
        isSuccess = true;
        _confettiController.play();
      });
    } else {
      setState(() {
        isError = true;
        errorMessage = "رمز التحقق غير صحيح، يرجى المحاولة مرة أخرى.";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    const double whiteContainerHeight = 530.0;

    return Scaffold(
      backgroundColor: backgroundColor,
      body: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: Stack(
          children: [
            Positioned.fill(child: Container(color: backgroundColor)),
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              height: screenHeight - whiteContainerHeight + 40,
              child: Image.asset(
                imagePath,
                fit: BoxFit.cover,
                alignment: Alignment.bottomCenter,
              ),
            ),
            if (isSuccess)
              Positioned.fill(
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
                  child: Container(color: Colors.black.withOpacity(0.1)),
                ),
              ),
            Positioned(
              top: 50,
              right: 20,
              child: IconButton(
                icon: const Icon(Icons.arrow_forward_ios, color: Colors.white),
                onPressed: () => Navigator.pop(context),
              ),
            ),
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              height: whiteContainerHeight,
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(40)),
                ),
                child: SafeArea(
                  top: false,
                  child: Column(
                    children: [
                      Container(
                        width: 50,
                        height: 5,
                        margin: const EdgeInsets.only(bottom: 25),
                        decoration: BoxDecoration(
                            color: Colors.grey[300],
                            borderRadius: BorderRadius.circular(10)),
                      ),
                      Expanded(
                        child: SingleChildScrollView(
                          child: isSuccess ? _successView() : _normalView(),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            if (isSuccess)
              Align(
                alignment: Alignment.topCenter,
                child: ConfettiWidget(
                  confettiController: _confettiController,
                  blastDirection: 3.14 / 2,
                  shouldLoop: false,
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _normalView() {
    return Column(
      children: [
        const Text("أدخل رمز التحقق",
            style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.w900,
                fontFamily: fontFamily)),
        const SizedBox(height: 10),
        Text("أرسلنا رمزاً مكوناً من 4 أرقام إلى\n${widget.phoneNumber}",
            textAlign: TextAlign.center,
            style: TextStyle(
                fontSize: 14,
                height: 1.6,
                color: Colors.grey[500],
                fontFamily: fontFamily)),
        const SizedBox(height: 35),

        /// OTP
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(4, (index) {
            Color borderColor = Colors.grey.shade300;
            if (isError) {
              borderColor = errorColor;
            } else if (_focusNodes[index].hasFocus ||
                _controllers[index].text.isNotEmpty) {
              borderColor = primaryColor;
            }

            return Container(
              margin: const EdgeInsets.symmetric(horizontal: 8),
              width: 62,
              height: 62,
              decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: borderColor, width: 1.5)),
              child: TextField(
                controller: _controllers[index],
                focusNode: _focusNodes[index],
                keyboardType: TextInputType.number,
                textAlign: TextAlign.center,
                maxLength: 1,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                decoration: const InputDecoration(
                    border: InputBorder.none, counterText: ''),
                onChanged: (v) {
                  if (isError) {
                    setState(() {
                      isError = false;
                      errorMessage = null;
                    });
                  }
                  if (v.isNotEmpty && index < 3) {
                    _focusNodes[index + 1].requestFocus();
                  }
                  setState(() {});
                },
              ),
            );
          }),
        ),

        const SizedBox(height: 25),

        if (_seconds > 0) ...[
          Text("00:${_seconds.toString().padLeft(2, '0')}",
              style: const TextStyle(
                  color: primaryColor,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  fontFamily: fontFamily)),
          const SizedBox(height: 5),
          Text("لم يتم إرسال الكود؟",
              style: TextStyle(
                  color: Colors.grey[400],
                  fontSize: 12,
                  fontFamily: fontFamily)),
        ] else
          TextButton(
            onPressed: _startTimer,
            child: const Text("إعادة إرسال الكود",
                style: TextStyle(
                    color: primaryColor,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    decoration: TextDecoration.underline,
                    fontFamily: fontFamily)),
          ),

        if (isError && errorMessage != null) ...[
          const SizedBox(height: 15),
          Text(errorMessage!,
              textAlign: TextAlign.center,
              style: const TextStyle(
                  color: errorColor,
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                  fontFamily: fontFamily)),
        ],

        const SizedBox(height: 30),

        SizedBox(
          width: double.infinity,
          height: 58,
          child: ElevatedButton(
            onPressed: isLoading ? null : _handleLogin,
            style: ElevatedButton.styleFrom(
              backgroundColor: primaryColor,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30)),
            ),
            child: isLoading
                ? const CircularProgressIndicator(color: Colors.white)
                : const Text("تسجيل الدخول",
                    style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontFamily: fontFamily)),
          ),
        ),

        const SizedBox(height: 15),

        SizedBox(
          width: double.infinity,
          height: 58,
          child: ElevatedButton(
            onPressed: () => Navigator.pop(context),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFF5F5F5),
              elevation: 0,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30)),
            ),
            child: const Text("إلغاء",
                style: TextStyle(
                    color: Colors.grey,
                    fontWeight: FontWeight.bold,
                    fontFamily: fontFamily)),
          ),
        ),
      ],
    );
  }

  Widget _successView() {
    return Column(
      children: [
        Container(
          width: 100,
          height: 100,
          decoration: BoxDecoration(
            color: primaryColor.withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          child: const Icon(Icons.check, size: 55, color: primaryColor),
        ),
        const SizedBox(height: 20),
        const Text("تم تسجيل دخولك بنجاح !",
            style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w900,
                fontFamily: fontFamily)),
        const SizedBox(height: 10),
        Text(
          "أهلاً وسهلاً بك في سهم\nابدأ رحلتك الأولى الآن.. أو تابع رحلتك الحالية على الخريطة",
          textAlign: TextAlign.center,
          style: TextStyle(
              fontSize: 14,
              height: 1.6,
              color: Colors.grey[500],
              fontFamily: fontFamily),
        ),
        const SizedBox(height: 30),
        SizedBox(
          width: double.infinity,
          height: 58,
          child: ElevatedButton(
            onPressed: () {
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (context) => const MainScreen()),
                (route) => false,
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: primaryColor,
              elevation: 0,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30)),
            ),
            child: const Text("الرئيسية",
                style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    fontFamily: fontFamily)),
          ),
        ),
      ],
    );
  }
}
