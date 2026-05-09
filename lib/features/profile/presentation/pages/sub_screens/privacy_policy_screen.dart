import 'package:flutter/material.dart';

class PrivacyPolicyScreen extends StatelessWidget {
  const PrivacyPolicyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const String exactText =
        "الخدمة كانت سريعة ودقيقة، والمندوب مهذب وحافظ على الوقت. أنصح به لأي حد يبحث عن احترافية الخدمة كانت سريعة ودقيقة، والمندوب مهذب وحافظ على الوقت. أنصح به لأي حد يبحث عن احترافية الخدمة كانت سريعة ودقيقة، والمندوب مهذب وحافظ على الوقت. أنصح به لأي حد يبحث عن احترافية الخدمة كانت سريعة ودقيقة، والمندوب مهذب وحافظ على الوقت. أنصح به لأي حد يبحث عن احترافية";

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildHeader(context),
                const SizedBox(height: 24),
                const Divider(
                    height: 1, thickness: 1, color: Color(0xFFF2F2F2)),
                const SizedBox(height: 24),
                _buildPolicySection(
                    title: "1- سياسة الخصوصية", body: exactText),
                _buildPolicySection(
                    title: "1- سياسة الخصوصية", body: exactText),
                _buildPolicySection(
                    title: "1- سياسة الخصوصية", body: exactText),
                _buildPolicySection(
                    title: "1- سياسة الخصوصية",
                    body: exactText,
                    showDivider: false),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildPolicySection({
    required String title,
    required String body,
    bool showDivider = true,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontFamily: "Norsal",
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: Color(0xFF111111),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          body,
          style: const TextStyle(
            fontFamily: "Norsal",
            fontSize: 9,
            fontWeight: FontWeight.w400,
            color: Color(0xFF8286AB),
            height: 1.88,
          ),
          textAlign: TextAlign.justify,
        ),
        const SizedBox(height: 16),
        if (showDivider) ...[
          Divider(
            height: 1,
            thickness: 0.5,
            color: const Color(0xFFA0B9CF).withOpacity(0.66),
          ),
          const SizedBox(height: 16),
        ],
      ],
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        const SizedBox(
          width: double.infinity,
          child: Text(
            "سياسة الخصوصية",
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
                border: Border.all(
                  color: const Color(0xFFF2F2F2),
                  width: 1,
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Image.asset("assets/images/arrow_r.png"),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
