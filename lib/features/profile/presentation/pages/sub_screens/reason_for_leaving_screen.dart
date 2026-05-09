import 'dart:ui';
import 'package:flutter/material.dart';
import 'final_delete_screen.dart';

class ReasonForLeavingScreen extends StatefulWidget {
  const ReasonForLeavingScreen({super.key});

  @override
  State<ReasonForLeavingScreen> createState() => _ReasonForLeavingScreenState();
}

class _ReasonForLeavingScreenState extends State<ReasonForLeavingScreen> {
  int _selectedIndex = 0;

  final List<String> _reasons = [
    "الأسعار مرتفعة",
    "مشاكل في تقنية التطبيق",
    "قلة توافر السكوترات",
    "لم أعد بحاجة للخدمة",
    "أسباب أخرى",
  ];

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: Colors.white,
        resizeToAvoidBottomInset: true,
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
                        "ساعدنا نتحسن",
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
                        "يؤسفنا رؤيتك تغادر، أخبرنا بالسبب لنتمكن من تحسين خدماتنا مستقبلاً",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontFamily: "Norsal",
                          fontSize: 14,
                          color: Color(0xFF8286AB),
                          height: 1.5,
                        ),
                      ),
                      const SizedBox(height: 32),
                      ...List.generate(_reasons.length, (index) {
                        return _buildReasonOption(
                          text: _reasons[index],
                          isSelected: _selectedIndex == index,
                          onTap: () {
                            setState(() {
                              _selectedIndex = index;
                            });
                          },
                        );
                      }),
                      const SizedBox(height: 24),
                      _buildNoteField(),
                      const SizedBox(height: 24),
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
                        onPressed: () {
                          _showFinalDeleteSheet(context);
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF26A9E0),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                          elevation: 0,
                        ),
                        child: const Text(
                          "تأكيد السبب",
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
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.of(context)
                              .popUntil((route) => route.isFirst);
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          side: const BorderSide(color: Color(0xFFF2F2F2)),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                          elevation: 0,
                        ),
                        child: const Text(
                          "إلغاء",
                          style: TextStyle(
                            fontFamily: "Norsal",
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF8286AB),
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

  void _showFinalDeleteSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      barrierColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) {
        return Stack(
          children: [
            GestureDetector(
              onTap: () => Navigator.pop(context),
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
                child: Container(
                  color: Colors.black.withOpacity(0.2),
                  width: double.infinity,
                  height: double.infinity,
                ),
              ),
            ),
            Align(
              alignment: Alignment.bottomCenter,
              child: Directionality(
                textDirection: TextDirection.rtl,
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius:
                        BorderRadius.vertical(top: Radius.circular(30)),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: 40,
                        height: 4,
                        decoration: BoxDecoration(
                          color: Colors.grey[300],
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                      const SizedBox(height: 32),
                      Container(
                        width: 80,
                        height: 80,
                        decoration: BoxDecoration(
                          color: const Color(0xFFFFEBEB),
                          shape: BoxShape.circle,
                        ),
                        child: Container(
                          margin: const EdgeInsets.all(12),
                          decoration: const BoxDecoration(
                            color: Color(0xFFFF0000),
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: Color(0x33FF0000),
                                blurRadius: 20,
                                offset: Offset(0, 10),
                              ),
                            ],
                          ),
                          child: const Icon(
                            Icons.close,
                            color: Colors.white,
                            size: 32,
                          ),
                        ),
                      ),
                      const SizedBox(height: 24),
                      const Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "حذف الحساب؟",
                            style: TextStyle(
                              fontFamily: "Norsal",
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF030712),
                            ),
                          ),
                          SizedBox(width: 8),
                          Icon(Icons.block, color: Color(0xFFE33D38), size: 24),
                        ],
                      ),
                      const SizedBox(height: 12),
                      const Text(
                        "هل أنت متأكد من حذف حسابك؟",
                        style: TextStyle(
                          fontFamily: "Norsal",
                          fontSize: 14,
                          color: Color(0xFF8286AB),
                        ),
                      ),
                      const SizedBox(height: 32),
                      SizedBox(
                        width: double.infinity,
                        height: 56,
                        child: ElevatedButton(
                          onPressed: () {
                            Navigator.pop(context);

                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const FinalDeleteScreen(),
                              ),
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFFE33D38),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(30),
                            ),
                            elevation: 0,
                          ),
                          child: const Text(
                            "حذف الحساب",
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
                          onPressed: () => Navigator.pop(context),
                          style: TextButton.styleFrom(
                            backgroundColor: const Color(0xFFFFF5F5),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(30),
                            ),
                          ),
                          child: const Text(
                            "تراجع",
                            style: TextStyle(
                              fontFamily: "Norsal",
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFFE33D38),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),
                    ],
                  ),
                ),
              ),
            ),
          ],
        );
      },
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
              "لماذا تود المغادرة؟",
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

  Widget _buildReasonOption({
    required String text,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        padding: const EdgeInsets.symmetric(horizontal: 20),
        height: 56,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(30),
          border: Border.all(
            color:
                isSelected ? const Color(0xFF26A9E0) : const Color(0xFFF2F2F2),
            width: 1,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              text,
              style: TextStyle(
                fontFamily: "Norsal",
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: isSelected
                    ? const Color(0xFF26A9E0)
                    : const Color(0xFF8286AB),
              ),
            ),
            Container(
              width: 20,
              height: 20,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: isSelected
                      ? const Color(0xFF26A9E0)
                      : const Color(0xFFC4C4C4),
                  width: isSelected ? 5 : 1,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNoteField() {
    return Stack(
      children: [
        Container(
          height: 130,
          margin: const EdgeInsets.only(top: 14),
          padding: EdgeInsets.zero,
          decoration: BoxDecoration(
            color: const Color(0xFFFAFAFA),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: const Color(0xFFF2F2F2)),
          ),
          child: TextField(
            maxLines: 5,
            textAlign: TextAlign.right,
            style: const TextStyle(
              fontFamily: "Norsal",
              fontSize: 12,
              color: Colors.black87,
            ),
            decoration: InputDecoration(
              border: InputBorder.none,
              hintText: "اكتب بالتفصيل هنا",
              hintStyle: const TextStyle(
                fontFamily: "Norsal",
                fontSize: 12,
                color: Color(0xFFC4C4C4),
              ),
              prefixIcon: Padding(
                padding: const EdgeInsets.fromLTRB(8, 14, 12, 0),
                child: Image.asset(
                  "assets/images/note.png",
                  width: 20,
                  height: 20,
                  fit: BoxFit.contain,
                  color: const Color(0xFFC4C4C4),
                ),
              ),
              prefixIconConstraints: const BoxConstraints(
                minWidth: 0,
                minHeight: 0,
              ),
              contentPadding: const EdgeInsets.only(top: 14, left: 12),
              alignLabelWithHint: true,
            ),
          ),
        ),
        Positioned(
          top: 0,
          right: 24,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.03),
                  blurRadius: 4,
                  offset: const Offset(0, 2),
                )
              ],
            ),
            child: const Text(
              "ملاحظات إضافية (أختيارية)",
              style: TextStyle(
                fontFamily: "Norsal",
                fontSize: 12,
                color: Color(0xFF8286AB),
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
