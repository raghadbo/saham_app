import 'package:flutter/material.dart';
import 'profile_menu_item.dart';
import 'profile_menu_item_data.dart';
import 'profile_section_title.dart';

class ProfileMenuGroup extends StatelessWidget {
  final String title;
  final List<ProfileMenuItemData> items;

  const ProfileMenuGroup({
    super.key,
    required this.title,
    required this.items,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (title.isNotEmpty) ...[
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4),
            child: ProfileSectionTitle(title: title),
          ),
          const SizedBox(height: 8),
        ],
        Container(
          decoration: BoxDecoration(
            color: const Color(0xFFF8F8F8), //
            borderRadius: BorderRadius.circular(16),
          ),
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Column(
            children: List.generate(
              items.length,
              (index) => ProfileMenuItem(
                data: items[index],
                isLast: index == items.length - 1,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
