import 'package:flutter/material.dart';
import 'reason_for_leaving_screen.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  bool _agreedToTerms = true;

  final TextEditingController _nameController =
      TextEditingController(text: "حمزة عبدالمطلب");
  final TextEditingController _phoneController =
      TextEditingController(text: "83622972");

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child: Column(
            children: [
              _buildHeader(context),
              const SizedBox(height: 24),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildLabel("الاسم الكامل"),
                      _buildTextField(_nameController, Icons.edit_outlined),
                      const SizedBox(height: 20),
                      Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                _buildLabel("المنطقة"),
                                _buildDropdown("ممشى الغدير"),
                              ],
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                _buildLabel("المدينة"),
                                _buildDropdown("الرياض"),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),
                      _buildLabel("رقم جوالك"),
                      _buildTextField(_phoneController, Icons.edit_outlined,
                          isPhone: true),
                      const SizedBox(height: 16),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          SizedBox(
                            height: 24,
                            width: 24,
                            child: Checkbox(
                              value: _agreedToTerms,
                              activeColor: const Color(0xFF26A9E0),
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(4)),
                              onChanged: (val) {
                                setState(() {
                                  _agreedToTerms = val!;
                                });
                              },
                            ),
                          ),
                          const SizedBox(width: 8),
                          Row(
                            children: [
                              const Text(
                                "اقر على ",
                                style: TextStyle(
                                    fontFamily: "Norsal",
                                    fontSize: 14,
                                    color: Colors.black54),
                              ),
                              GestureDetector(
                                onTap: () {},
                                child: const Text(
                                  "سياسة الخصوصية والشروط والأحكام",
                                  style: TextStyle(
                                    fontFamily: "Norsal",
                                    fontSize: 14,
                                    color: Color(0xFF26A9E0),
                                    decoration: TextDecoration.underline,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      const SizedBox(height: 24),
                      GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  const ReasonForLeavingScreen(),
                            ),
                          );
                        },
                        child: Container(
                          height: 56,
                          decoration: BoxDecoration(
                            color: const Color(0xFFFFF0F0),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          child: Row(
                            children: [
                              Container(
                                width: 32,
                                height: 32,
                                decoration: BoxDecoration(
                                  color: const Color(0xFFFFE5E5),
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                      color: const Color(0xFFFFCCD5)),
                                ),
                                child: const Icon(Icons.person_remove_outlined,
                                    color: Color(0xFFE33D38), size: 18),
                              ),
                              const SizedBox(width: 12),
                              const Text(
                                "حذف الحساب",
                                style: TextStyle(
                                  fontFamily: "Norsal",
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.black87,
                                ),
                              ),
                              const Spacer(),
                              const Icon(Icons.arrow_back_ios,
                                  size: 16, color: Color(0xFFC4C4C4)),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 80),
                    ],
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  children: [
                    SizedBox(
                      width: double.infinity,
                      height: 56,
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
                          "حفظ",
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
                      child: OutlinedButton(
                        onPressed: () => Navigator.pop(context),
                        style: OutlinedButton.styleFrom(
                          side: const BorderSide(color: Color(0xFFF2F2F2)),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                        ),
                        child: const Text(
                          "إلغاء التعديل",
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

  Widget _buildHeader(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 24, left: 16, right: 16),
      child: Stack(
        alignment: Alignment.center,
        children: [
          const SizedBox(
            width: double.infinity,
            child: Text(
              "تعديل الملف الشخصي",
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
                  child: Image.asset("assets/images/arrow_r.png"),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLabel(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8, right: 12),
      child: Text(
        text,
        textAlign: TextAlign.right,
        style: const TextStyle(
          fontFamily: "Norsal",
          fontSize: 12,
          color: Color(0xFF8286AB),
        ),
      ),
    );
  }

  Widget _buildTextField(TextEditingController controller, IconData icon,
      {bool isPhone = false}) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFFAFAFA),
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: const Color(0xFFF2F2F2)),
      ),
      child: TextField(
        controller: controller,
        textAlign: TextAlign.right,
        style: const TextStyle(
            fontFamily: "Norsal", fontSize: 14, fontWeight: FontWeight.w600),
        decoration: InputDecoration(
          border: InputBorder.none,
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          suffixIcon: Padding(
            padding: const EdgeInsets.only(left: 12, right: 12),
            child: Icon(icon, color: const Color(0xFFC4C4C4), size: 18),
          ),
          suffixIconConstraints: const BoxConstraints(minWidth: 40),
        ),
      ),
    );
  }

  Widget _buildDropdown(String value) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      height: 56,
      decoration: BoxDecoration(
        color: const Color(0xFFFAFAFA),
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: const Color(0xFFF2F2F2)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            value,
            style: const TextStyle(
                fontFamily: "Norsal",
                fontSize: 14,
                fontWeight: FontWeight.w600),
          ),
          const Icon(Icons.keyboard_arrow_down, color: Color(0xFFC4C4C4)),
        ],
      ),
    );
  }
}
