import 'package:flutter/material.dart';

class MyTripsScreen extends StatelessWidget {
  const MyTripsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
            child: Column(
              children: [
                _buildHeader(context),
                const SizedBox(height: 24),
                const Divider(
                    height: 1, thickness: 1, color: Color(0xFFF2F2F2)),
                const SizedBox(height: 24),
                _buildTripCard(),
                const SizedBox(height: 16),
                _buildTripCard(),
                const SizedBox(height: 16),
                _buildTripCard(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTripCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: const Color(0xFFF2F2F2),
          width: 0.5,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.02),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Scooter #12",
                      style: TextStyle(
                        fontFamily: "Norsal",
                        fontSize: 15, //
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF111111),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      runSpacing: 6,
                      children: [
                        _buildMiniStat(
                          iconPath: "assets/images/ic_battery.png",
                          content: const Text(
                            "92%",
                            style: TextStyle(
                              fontFamily: "Norsal",
                              fontSize: 9, //
                              fontWeight: FontWeight.w500,
                              color: Color(0xFF8286AB),
                            ),
                          ),
                        ),
                        _buildMiniStat(
                          iconPath: "assets/images/ic_distance.png",
                          content: const Text(
                            "تكفي 150 ك.م",
                            style: TextStyle(
                              fontFamily: "Norsal",
                              fontSize: 9,
                              fontWeight: FontWeight.w500,
                              color: Color(0xFF8286AB),
                            ),
                          ),
                        ),
                        _buildMiniStat(
                          iconPath: "assets/images/ic_price_tag.png",
                          content: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Text(
                                "2",
                                style: TextStyle(
                                  fontFamily: "Norsal",
                                  fontSize: 9,
                                  fontWeight: FontWeight.w500,
                                  color: Color(0xFF8286AB),
                                ),
                              ),
                              const SizedBox(width: 2),
                              Image.asset(
                                "assets/images/saudi_riyal_symbol.png",
                                height: 8, // حجم صغير يناسب النص 9px
                                fit: BoxFit.contain,
                                color: const Color(0xFF8286AB),
                              ),
                              const SizedBox(width: 2),
                              const Text(
                                "/ 30 دقيقة",
                                style: TextStyle(
                                  fontFamily: "Norsal",
                                  fontSize: 9,
                                  fontWeight: FontWeight.w500,
                                  color: Color(0xFF8286AB),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    _buildInfoRow(
                      iconPath: "assets/images/ic_invoice.png",
                      label: "التكلفة",
                      valueWidget: Row(
                        children: [
                          const Text(
                            "22",
                            style: TextStyle(
                              fontFamily: "Norsal",
                              fontSize: 14, //
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF26A9E0), //
                            ),
                          ),
                          const SizedBox(width: 4),
                          Image.asset(
                            "assets/images/saudi_riyal_symbol.png",
                            height: 10,
                            fit: BoxFit.contain,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 9),
                    _buildInfoRow(
                      iconPath: "assets/images/ic_clock.png",
                      label: "المدة",
                      valueWidget: const Text(
                        "40:55 دقيقة",
                        style: TextStyle(
                          fontFamily: "Norsal",
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF26A9E0),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              Container(
                width: 111,
                height: 109,
                decoration: BoxDecoration(
                  color: const Color(0xFFE3F6FF),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.asset(
                    "assets/images/scooter_image.png",
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            height: 44,
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF26A9E0),
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
              child: const Text(
                "بدء رحلة جديدة",
                style: TextStyle(
                  fontFamily: "Norsal",
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMiniStat({required String iconPath, required Widget content}) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Image.asset(
          iconPath,
          width: 14,
          height: 14,
          fit: BoxFit.contain,
        ),
        const SizedBox(width: 4),
        content,
      ],
    );
  }

  Widget _buildInfoRow({
    required String iconPath,
    required String label,
    required Widget valueWidget,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            Image.asset(
              iconPath,
              width: 24,
              height: 24,
            ),
            const SizedBox(width: 8),
            Text(
              label,
              style: const TextStyle(
                fontFamily: "Norsal",
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: Color(0xFF030712),
              ),
            ),
          ],
        ),
        valueWidget,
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
            "رحلاتي",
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
