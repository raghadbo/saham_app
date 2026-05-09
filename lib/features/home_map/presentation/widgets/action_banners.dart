import 'package:flutter/material.dart';

class ActionBanners {
  static Widget buildGroupRide(
      {VoidCallback? onTapGroup, VoidCallback? onTapJoin}) {
    return _baseBanner(
        iconRight: 'assets/images/group_add.png',
        textRight: "بدء رحلة جماعية",
        isRightImage: true,
        iconLeft: 'assets/images/groups.png',
        textLeft: "انضمام الآن",
        isLeftImage: true,
        onTapRight: onTapGroup,
        onTapLeft: onTapJoin);
  }

  static Widget buildNormal(
      {VoidCallback? onTapOther, VoidCallback? onTapJoin}) {
    return _baseBanner(
        iconRight: Icons.person_add_alt_1_outlined,
        textRight: "بدء رحلة أخرى",
        iconLeft: Icons.group_outlined,
        textLeft: "انضمام الآن",
        onTapRight: onTapOther,
        onTapLeft: onTapJoin);
  }

  static Widget _baseBanner({
    dynamic iconRight,
    required String textRight,
    bool isRightImage = false,
    dynamic iconLeft,
    required String textLeft,
    bool isLeftImage = false,
    VoidCallback? onTapRight,
    VoidCallback? onTapLeft,
  }) {
    return Container(
      height: 60,
      decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(30),
          boxShadow: [
            BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 10,
                offset: const Offset(0, 4))
          ]),
      child: Directionality(
        textDirection: TextDirection.rtl,
        child: Row(
          children: [
            Expanded(
                child: InkWell(
                    onTap: onTapRight,
                    child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          isRightImage
                              ? Image.asset(iconRight,
                                  width: 24, color: const Color(0xFF26A9E0))
                              : Icon(iconRight, color: const Color(0xFF26A9E0)),
                          const SizedBox(width: 8),
                          Text(textRight,
                              style: const TextStyle(
                                  fontFamily: 'Norsal',
                                  fontWeight: FontWeight.bold,
                                  fontSize: 13))
                        ]))),
            Container(width: 1, height: 30, color: Colors.grey.shade300),
            Expanded(
                child: InkWell(
                    onTap: onTapLeft,
                    child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          isLeftImage
                              ? Image.asset(iconLeft,
                                  width: 24, color: const Color(0xFF26A9E0))
                              : Icon(iconLeft, color: const Color(0xFF26A9E0)),
                          const SizedBox(width: 8),
                          Text(textLeft,
                              style: const TextStyle(
                                  fontFamily: 'Norsal',
                                  fontWeight: FontWeight.bold,
                                  fontSize: 13))
                        ]))),
          ],
        ),
      ),
    );
  }
}
