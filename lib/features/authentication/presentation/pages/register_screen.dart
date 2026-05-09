import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'otp_screen.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController nameController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();

  String? selectedCity;
  String? selectedDistrict;
  bool isAgreed = false;

  static const Color primaryColor = Color(0xFF2996CC);
  static const Color backgroundColor = Color(0xFF22A4E2);
  static const Color fieldFillColor = Color(0xFFF9F9F9);
  static const String fontFamily = 'Norsal';

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    const double whiteContainerHeight = 480.0;

    return Scaffold(
      backgroundColor: backgroundColor,
      body: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: Stack(
          children: [
            Positioned.fill(
              child: Container(
                color: Color(0xFF22A4E2),
              ),
            ),
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              height: screenHeight - whiteContainerHeight + 50,
              child: Image.asset(
                'assets/images/create_account_image.png',
                fit: BoxFit.contain,
                alignment: Alignment.bottomCenter,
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
                padding: const EdgeInsets.fromLTRB(24, 30, 24, 20),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(40)),
                ),
                child: SingleChildScrollView(
                  child: Form(
                    key: _formKey,
                    child: Column(
                      children: [
                        const Text(
                          "إنشاء حساب",
                          style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.w900,
                              fontFamily: fontFamily),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          "بقي عليك بس تفاصيل بسيطة علشان\nتبدأ رحلتك",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                              color: Colors.grey[500],
                              fontSize: 14,
                              height: 1.5,
                              fontFamily: fontFamily),
                        ),
                        const SizedBox(height: 35),
                        _buildLabelField(
                          label: "الاسم الكامل",
                          child: TextFormField(
                            controller: nameController,
                            decoration: _inputDecoration(hint: "أدخل اسمك هنا"),
                            validator: (v) =>
                                v == null || v.isEmpty ? "الاسم مطلوب" : null,
                          ),
                        ),
                        const SizedBox(height: 20),
                        Row(
                          children: [
                            Expanded(
                              child: _buildLabelField(
                                label: "المنطقة",
                                child: _buildDropdown(
                                  hint: "اختر",
                                  value: selectedDistrict,
                                  items: ["", "التحلية"],
                                  onChanged: (v) =>
                                      setState(() => selectedDistrict = v),
                                ),
                              ),
                            ),
                            const SizedBox(width: 15),
                            Expanded(
                              child: _buildLabelField(
                                label: "المدينة",
                                child: _buildDropdown(
                                  hint: "اختر",
                                  value: selectedCity,
                                  items: ["مكة", "جدة"],
                                  onChanged: (v) =>
                                      setState(() => selectedCity = v),
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 20),
                        _buildLabelField(
                          label: "رقم جوالك",
                          child: TextFormField(
                            controller: phoneController,
                            keyboardType: TextInputType.number,
                            maxLength: 9,
                            inputFormatters: [
                              FilteringTextInputFormatter.digitsOnly
                            ],
                            validator: (v) => v == null || v.length != 9
                                ? "يجب إدخال 9 أرقام"
                                : null,
                            decoration: _inputDecoration().copyWith(
                              prefixIcon: Padding(
                                padding: const EdgeInsets.all(12),
                                child: Image.asset(
                                  'assets/images/saudi_flag.png',
                                  width: 28,
                                ),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 25),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            GestureDetector(
                              onTap: () {},
                              child: const Text(
                                "أقر على سياسة الخصوصية والشروط والأحكام",
                                style: TextStyle(
                                    fontSize: 12,
                                    color: primaryColor,
                                    decoration: TextDecoration.underline,
                                    fontWeight: FontWeight.bold,
                                    fontFamily: fontFamily),
                              ),
                            ),
                            Checkbox(
                              value: isAgreed,
                              activeColor: primaryColor,
                              onChanged: (v) => setState(() => isAgreed = v!),
                            ),
                          ],
                        ),
                        const SizedBox(height: 25),
                        SizedBox(
                          width: double.infinity,
                          height: 56,
                          child: ElevatedButton(
                            onPressed: _submit,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: primaryColor,
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(30)),
                            ),
                            child: const Text(
                              "تأكيد وإنشاء الحساب",
                              style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  fontFamily: fontFamily,
                                  color: Colors.white),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _submit() {
    if (_formKey.currentState!.validate()) {
      if (!isAgreed) {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
          content: Text("يرجى الموافقة على الشروط"),
          backgroundColor: Colors.red,
        ));
        return;
      }

      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => OtpScreen(
            phoneNumber: "+966 ${phoneController.text}",
            flow: AuthFlow.register,
          ),
        ),
      );
    }
  }

  Widget _buildLabelField({required String label, required Widget child}) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        child,
        Positioned(
          top: -10,
          right: 20,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 5),
            color: Colors.white,
            child: Text(
              label,
              style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey[400],
                  fontWeight: FontWeight.bold,
                  fontFamily: fontFamily),
            ),
          ),
        ),
      ],
    );
  }

  InputDecoration _inputDecoration({String? hint}) {
    return InputDecoration(
      hintText: hint,
      filled: true,
      fillColor: fieldFillColor,
      counterText: "",
      border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(30), borderSide: BorderSide.none),
    );
  }

  Widget _buildDropdown({
    required String? value,
    required List<String> items,
    required Function(String?) onChanged,
    required String hint,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
          color: fieldFillColor, borderRadius: BorderRadius.circular(30)),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: value,
          hint: Text(
            hint,
            style: const TextStyle(fontFamily: fontFamily),
          ),
          isExpanded: true,
          items: items
              .map((e) => DropdownMenuItem(
                    value: e,
                    child: Text(
                      e,
                      style: const TextStyle(fontFamily: fontFamily),
                    ),
                  ))
              .toList(),
          onChanged: onChanged,
        ),
      ),
    );
  }
}
