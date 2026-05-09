import 'package:flutter/material.dart';

class CommonQuestionsScreen extends StatelessWidget {
  const CommonQuestionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> faqList = [
      {
        "q": "1- هل التطبيق يشارك كذا شخص؟",
        "a":
            "التطبيق ممتاز جداً وانبسطت انا وصحابي اوي وهنجربها مرة تانية وهقول العيلة وصحابي كلهم ويجربوها التطبيق ممتاز جداً وانبسطت انا وصحابي اوي وهنجربها مرة تانية وهقول العيلة وصحابي كلهم ويجربوها"
      },
      {
        "q": "2- هل التطبيق يشارك كذا شخص؟",
        "a":
            "التطبيق ممتاز جداً وانبسطت انا وصحابي اوي وهنجربها مرة تانية وهقول العيلة وصحابي كلهم ويجربوها التطبيق ممتاز جداً وانبسطت انا وصحابي اوي وهنجربها مرة تانية وهقول العيلة وصحابي كلهم ويجربوها"
      },
      {
        "q": "3- هل التطبيق يشارك كذا شخص؟",
        "a":
            "التطبيق ممتاز جداً وانبسطت انا وصحابي اوي وهنجربها مرة تانية وهقول العيلة وصحابي كلهم ويجربوها التطبيق ممتاز جداً وانبسطت انا وصحابي اوي وهنجربها مرة تانية وهقول العيلة وصحابي كلهم ويجربوها"
      },
      {
        "q": "4- هل التطبيق يشارك كذا شخص؟",
        "a":
            "التطبيق ممتاز جداً وانبسطت انا وصحابي اوي وهنجربها مرة تانية وهقول العيلة وصحابي كلهم ويجربوها التطبيق ممتاز جداً وانبسطت انا وصحابي اوي وهنجربها مرة تانية وهقول العيلة وصحابي كلهم ويجربوها"
      },
      {
        "q": "5- هل التطبيق يشارك كذا شخص؟",
        "a":
            "التطبيق ممتاز جداً وانبسطت انا وصحابي اوي وهنجربها مرة تانية وهقول العيلة وصحابي كلهم ويجربوها التطبيق ممتاز جداً وانبسطت انا وصحابي اوي وهنجربها مرة تانية وهقول العيلة وصحابي كلهم ويجربوها"
      },
    ];

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          centerTitle: true,
          title: const Text(
            "الأسئلة الشائعة",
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
        body: ListView.separated(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
          itemCount: faqList.length,
          separatorBuilder: (context, index) => const SizedBox(height: 24),
          itemBuilder: (context, index) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  faqList[index]['q']!,
                  style: const TextStyle(
                    fontFamily: 'Norsal',
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                    color: Colors.black,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  faqList[index]['a']!,
                  style: const TextStyle(
                    fontFamily: 'Norsal',
                    fontWeight: FontWeight.normal,
                    fontSize: 11,
                    color: Color(0xFF8286AB),
                    height: 1.6,
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
