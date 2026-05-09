import 'package:flutter/material.dart';
import 'package:saham_app/features/profile/presentation/pages/sub_screens/add_review_screen.dart';

class RateAppScreen extends StatelessWidget {
  const RateAppScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // بيانات وهمية
    final List<Map<String, dynamic>> reviews = [
      {
        "name": "يوسف محمد",
        "location": "ممشى الغدير, الرياض",
        "rating": 4.7,
        "time": "اليوم 2:00 صباحاً",
        "comment":
            "التطبيق ممتاز جداً وانبسطت انا وصحابي اوي وهنجربها مره تانية وهقول العيلة وصحابي كلهم ويجربوها",
        "image": "assets/images/profile_photo.png"
      },
      {
        "name": "مها العفاز",
        "location": "ممشى الغدير, الرياض",
        "rating": 4.7,
        "time": "اليوم 2:00 صباحاً",
        "comment":
            "التطبيق ممتاز جداً وانبسطت انا وصحابي اوي وهنجربها مره تانية وهقول العيلة وصحابي كلهم ويجربوها",
        "image": "assets/images/profile_photo.png"
      },
      {
        "name": "احمد البنان",
        "location": "ممشى الغدير, الرياض",
        "rating": 4.7,
        "time": "اليوم 2:00 صباحاً",
        "comment":
            "التطبيق ممتاز جداً وانبسطت انا وصحابي اوي وهنجربها مره تانية وهقول العيلة وصحابي كلهم ويجربوها",
        "image": "assets/images/profile_photo.png"
      },
      {
        "name": "أمل المحمدي",
        "location": "ممشى الغدير, الرياض",
        "rating": 4.7,
        "time": "اليوم 2:00 صباحاً",
        "comment":
            "التطبيق ممتاز جداً وانبسطت انا وصحابي اوي وهنجربها مره تانية وهقول العيلة وصحابي كلهم ويجربوها",
        "image": "assets/images/profile_photo.png"
      },
      {
        "name": "أمل المحمدي",
        "location": "ممشى الغدير, الرياض",
        "rating": 4.7,
        "time": "اليوم 2:00 صباحاً",
        "comment":
            "التطبيق ممتاز جداً وانبسطت انا وصحابي اوي وهنجربها مره تانية وهقول العيلة وصحابي كلهم ويجربوها",
        "image": "assets/images/profile_photo.png"
      },
    ];

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: const Color(0xFFF5F5F5),
        appBar: AppBar(
          backgroundColor: const Color(0xFFF5F5F5),
          elevation: 0,
          centerTitle: true,
          title: const Text(
            "التقييمات",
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
        body: Column(
          children: [
            Expanded(
              child: ListView.separated(
                padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                itemCount: reviews.length,
                separatorBuilder: (context, index) =>
                    const SizedBox(height: 10),
                itemBuilder: (context, index) {
                  final review = reviews[index];
                  return _buildReviewCard(review);
                },
              ),
            ),
            Container(
              padding: const EdgeInsets.all(20),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 10,
                    offset: Offset(0, -4),
                  ),
                ],
              ),
              child: SafeArea(
                child: SizedBox(
                  width: double.infinity,
                  height: 55,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const AddReviewScreen(),
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF26A9E0),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                      elevation: 0,
                    ),
                    child: const Text(
                      "إضافة تقييم",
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
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildReviewCard(Map<String, dynamic> review) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 14),
      decoration: BoxDecoration(
        color: const Color(0xFFFBFBFB),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 45,
                height: 45,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  image: DecorationImage(
                    image: AssetImage(review['image']),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          review['name'],
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 15,
                            fontFamily: 'Norsal',
                          ),
                        ),
                        Row(
                          children: [
                            const Icon(Icons.calendar_today_outlined,
                                size: 14, color: Colors.grey),
                            const SizedBox(width: 4),
                            Text(
                              review['time'],
                              style: const TextStyle(
                                color: Colors.grey,
                                fontSize: 10,
                                fontFamily: 'Norsal',
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        const Icon(Icons.location_on_outlined,
                            size: 16, color: Color(0xFF26A9E0)),
                        const SizedBox(width: 2),
                        Text(
                          review['location'],
                          style: const TextStyle(
                            color: Color(0xFF26A9E0),
                            fontSize: 11,
                            fontFamily: 'Norsal',
                          ),
                        ),
                        const SizedBox(width: 12),
                        const Text(
                          "4.7",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 12,
                            fontFamily: 'Norsal',
                          ),
                        ),
                        const SizedBox(width: 2),
                        const Icon(Icons.star,
                            color: Color(0xFFFFC107), size: 16),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Padding(
            padding: const EdgeInsets.only(right: 55),
            child: Text(
              review['comment'],
              style: TextStyle(
                color: const Color(0xFF6B7280),
                fontSize: 11,
                height: 1.5,
                fontFamily: 'Norsal',
              ),
            ),
          ),
        ],
      ),
    );
  }
}
