import 'package:flutter/material.dart';

class AddReviewScreen extends StatefulWidget {
  const AddReviewScreen({super.key});

  @override
  State<AddReviewScreen> createState() => _AddReviewScreenState();
}

class _AddReviewScreenState extends State<AddReviewScreen> {
  int _selectedRating = 0;
  final List<String> _selectedTags = [];
  final TextEditingController _noteController = TextEditingController();

  final List<String> _tags = [
    "🔥 تجربة رهيبة",
    "⚡ السكوتر سريع",
    "📱 التطبيق سهل",
    "💰 السعر مناسب",
  ];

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
            "تقييم التطبيق",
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
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 10),
              const Text(
                "كيف كانت تجربتك؟",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF004F70),
                  fontFamily: 'Norsal',
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                "رأيك يهمنا عشان نحسن الخدمة ونخلي تجربتك الجاية احلى",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey,
                  fontFamily: 'Norsal',
                ),
              ),
              const SizedBox(height: 25),
              Container(
                padding:
                    const EdgeInsets.symmetric(vertical: 15, horizontal: 10),
                decoration: BoxDecoration(
                  color: const Color(0xFFFBFBFB),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: const Color(0xFFF2F2F2)),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: List.generate(5, (index) {
                    int starIndex = index + 1;
                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          _selectedRating = starIndex;
                        });
                      },
                      child: Icon(
                        starIndex <= _selectedRating
                            ? Icons.star_rounded
                            : Icons.star_outline_rounded,
                        color: starIndex <= _selectedRating
                            ? const Color(0xFFFFC107)
                            : Colors.grey.shade300,
                        size: 45,
                      ),
                    );
                  }),
                ),
              ),
              const SizedBox(height: 10),
              AnimatedOpacity(
                opacity: _selectedRating > 0 ? 1.0 : 0.0,
                duration: const Duration(milliseconds: 300),
                child: Text(
                  _getRatingText(),
                  style: const TextStyle(
                    color: Color(0xFFFFC107),
                    fontWeight: FontWeight.bold,
                    fontFamily: 'Norsal',
                    fontSize: 16,
                  ),
                ),
              ),
              const SizedBox(height: 25),
              const Align(
                alignment: Alignment.centerRight,
                child: Text(
                  "وش اللي عجبك؟",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF50555C),
                    fontFamily: 'Norsal',
                  ),
                ),
              ),
              const SizedBox(height: 15),
              Wrap(
                spacing: 12,
                runSpacing: 12,
                alignment: WrapAlignment.center,
                children: _tags.map((tag) {
                  final isSelected = _selectedTags.contains(tag);
                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        if (isSelected) {
                          _selectedTags.remove(tag);
                        } else {
                          _selectedTags.add(tag);
                        }
                      });
                    },
                    child: Container(
                      width: (MediaQuery.of(context).size.width / 2) - 26,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? const Color(0xFFE0F7FA)
                            : const Color(0xFFFBFBFB),
                        borderRadius: BorderRadius.circular(50),
                        border: Border.all(
                          color: isSelected
                              ? const Color(0xFF26A9E0)
                              : const Color(0xFFF2F2F2),
                        ),
                      ),
                      child: Text(
                        tag,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: isSelected
                              ? const Color(0xFF007FA3)
                              : const Color(0xFF8286AB),
                          fontFamily: 'Norsal',
                          fontWeight: FontWeight.bold,
                          fontSize: 13,
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
              const SizedBox(height: 35),
              Stack(
                clipBehavior: Clip.none,
                children: [
                  Container(
                    height: 140,
                    decoration: BoxDecoration(
                      color: const Color(0xFFFBFBFB),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: const Color(0xFFF2F2F2)),
                    ),
                    child: TextField(
                      controller: _noteController,
                      maxLines: 5,
                      style:
                          const TextStyle(fontFamily: 'Norsal', fontSize: 13),
                      decoration: const InputDecoration(
                        hintText: "اكتب بالتفصيل هنا",
                        hintStyle: TextStyle(
                            color: Color(0xFFBDBDBD),
                            fontSize: 13,
                            fontFamily: 'Norsal'),
                        contentPadding: EdgeInsets.all(20),
                        border: InputBorder.none,
                        suffixIcon: Padding(
                          padding: EdgeInsets.only(left: 15, bottom: 80),
                          child:
                              Icon(Icons.edit_note, color: Color(0xFF8286AB)),
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    top: -12,
                    right: 20,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 2),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Text(
                        "ملاحظات إضافية (أختيارية)",
                        style: TextStyle(
                          fontSize: 12,
                          color: Color(0xFF8286AB),
                          fontWeight: FontWeight.bold,
                          fontFamily: 'Norsal',
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 40),
              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF26A9E0),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                    elevation: 0,
                  ),
                  child: const Text(
                    "إرسال التقييم",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      fontFamily: 'Norsal',
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  String _getRatingText() {
    switch (_selectedRating) {
      case 5:
        return "ممتازة!";
      case 4:
        return "ممتازة!";
      case 3:
        return "جيدة";
      case 2:
        return "مقبولة";
      case 1:
        return "سيئة";
      default:
        return "";
    }
  }
}
