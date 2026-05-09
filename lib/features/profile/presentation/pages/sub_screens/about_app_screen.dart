import 'package:flutter/material.dart';

class AboutAppScreen extends StatelessWidget {
  const AboutAppScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          centerTitle: true,
          title: const Text(
            "عن التطبيق",
            style: TextStyle(
              color: Colors.black,
              fontWeight: FontWeight.bold,
              fontFamily: 'Norsal',
              fontSize: 20,
            ),
          ),
          leading: IconButton(
            icon: Container(
              padding: const EdgeInsets.all(5),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.2),
                    blurRadius: 5,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: const Icon(Icons.arrow_back_ios_new,
                  size: 18, color: Colors.black),
            ),
            onPressed: () => Navigator.pop(context),
          ),
        ),
        body: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 20),
              Image.asset(
                "assets/images/saham_logo_blue.png",
                height: 100,
                errorBuilder: (context, error, stackTrace) => const Icon(
                    Icons.electric_scooter,
                    size: 80,
                    color: Color(0xFF26A9E0)),
              ),
              const SizedBox(height: 30),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "الهدف من التطبيق",
                      style: TextStyle(
                        fontFamily: 'Norsal',
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF004F70),
                      ),
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      "تمكين المستخدم من استئجار سكوتر كهربائي بسهولة، تشغيله عبر QR، إدارة باقاته، وتتبع الرحلة والمشتريات. تمكين المستخدم من استئجار سكوتر كهربائي بسهولة، تشغيله عبر QR، إدارة باقاته، وتتبع الرحلة والمشتريات.",
                      textAlign: TextAlign.right, // ✅ ضبط اتجاه النص
                      style: TextStyle(
                        fontFamily: 'Norsal',
                        fontSize: 12,
                        color: Color(0xFF8286AB),
                        height: 1.6,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildRoundedImage(
                      "assets/images/about_1.png",
                      width: 110,
                      height: 169,
                    ),
                    const SizedBox(width: 12),
                    Column(
                      children: [
                        _buildRoundedImage(
                          "assets/images/about_2.png",
                          width: 110,
                          height: 81.5,
                        ),
                        const SizedBox(height: 11),
                        _buildRoundedImage(
                          "assets/images/about_3.png",
                          width: 110,
                          height: 81.5,
                        ),
                      ],
                    ),
                    const SizedBox(width: 12),
                    _buildRoundedImage(
                      "assets/images/about_4.png",
                      width: 110,
                      height: 169,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "التطبيق في متناول يدك",
                      style: TextStyle(
                        fontFamily: 'Norsal',
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF004F70),
                      ),
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      "متاح على نظامي iOS و Android — كل ما عليك هو تحميل التطبيق، إنشاء حساب، والبدء في التوصيل خلال دقائق.",
                      textAlign: TextAlign.right,
                      style: TextStyle(
                        fontFamily: 'Norsal',
                        fontSize: 12,
                        color: Color(0xFF8286AB),
                        height: 1.6,
                      ),
                    ),
                    const SizedBox(height: 24),
                    const Text(
                      "لماذا سهم؟",
                      style: TextStyle(
                        fontFamily: 'Norsal',
                        fontSize: 18,
                        fontWeight: FontWeight.w600, // ✅ SemiBold
                        color: Color(0xFF004F70),
                      ),
                    ),
                    const SizedBox(height: 12),
                    _buildFeatureItem("توصيل فوري أو بموعد:",
                        "اختر التوصيل الفوري أو حدد الوقت المناسب."),
                    const SizedBox(height: 12),
                    _buildFeatureItem(
                        "تتبع شحنتك:", "كن على اطلاع بمكان طلبك في كل لحظة."),
                    const SizedBox(height: 12),
                    _buildFeatureItem(
                        "دعم فني 24/7:", "فريقنا جاهز لمساعدتك في أي وقت."),
                    const SizedBox(height: 40),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildRoundedImage(String imagePath,
      {required double width, required double height}) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        image: DecorationImage(
          image: AssetImage(imagePath),
          fit: BoxFit.cover,
        ),
        color: Colors.grey[200],
      ),
    );
  }

  Widget _buildFeatureItem(String title, String desc) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          margin: const EdgeInsets.only(top: 4, left: 0),
          child:
              const Icon(Icons.check_box, color: Color(0xFF4CAF50), size: 18),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: RichText(
            textAlign: TextAlign.right,
            text: TextSpan(
              style: const TextStyle(
                fontFamily: 'Norsal',
                fontSize: 12,
                color: Color(0xFF8286AB),
                height: 1.5,
              ),
              children: [
                TextSpan(
                  text: "$title ",
                  style: const TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                TextSpan(text: desc),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
