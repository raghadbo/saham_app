import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class NotificationSettingsScreen extends StatefulWidget {
  const NotificationSettingsScreen({super.key});

  @override
  State<NotificationSettingsScreen> createState() =>
      _NotificationSettingsScreenState();
}

class _NotificationSettingsScreenState
    extends State<NotificationSettingsScreen> {
  bool _tripStatus = true;
  bool _safetyFirst = false;
  bool _greatOffers = true;
  bool _communityVibes = true;

  @override
  void initState() {
    super.initState();
    _loadSettings();
  }

  Future<void> _loadSettings() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _tripStatus = prefs.getBool('tripStatus') ?? true;
      _safetyFirst = prefs.getBool('safetyFirst') ?? false;
      _greatOffers = prefs.getBool('greatOffers') ?? true;
      _communityVibes = prefs.getBool('communityVibes') ?? true;
    });
  }

  Future<void> _saveSettings() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('tripStatus', _tripStatus);
    await prefs.setBool('safetyFirst', _safetyFirst);
    await prefs.setBool('greatOffers', _greatOffers);
    await prefs.setBool('communityVibes', _communityVibes);
  }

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
            "الإشعارات",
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
              child: SingleChildScrollView(
                padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Padding(
                      padding: EdgeInsets.only(bottom: 12),
                      child: Text(
                        "رحلاتك",
                        style: TextStyle(
                          fontFamily: 'Norsal',
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF8286AB),
                        ),
                      ),
                    ),
                    _buildSettingsCard(
                      children: [
                        _buildSwitchRow(
                          title: "حالة الرحلة",
                          subtitle: "تنبيهات البدء والانتهاء، والإيصالات.",
                          value: _tripStatus,
                          onChanged: (v) => setState(() => _tripStatus = v),
                        ),
                        const SizedBox(height: 12),
                        _buildSwitchRow(
                          title: "السلامة أولاً",
                          subtitle: "تحذيرات المناطق، ومستوى البطارية الحرج.",
                          value: _safetyFirst,
                          onChanged: (v) => setState(() => _safetyFirst = v),
                          tag: "مطلوب",
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),
                    const Padding(
                      padding: EdgeInsets.only(bottom: 12),
                      child: Text(
                        "عروض وأشياء ممتعة",
                        style: TextStyle(
                          fontFamily: 'Norsal',
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF8286AB),
                        ),
                      ),
                    ),
                    _buildSettingsCard(
                      children: [
                        _buildSwitchRow(
                          title: "عروض رائعة",
                          subtitle: "خصومات وأكواد فتح قفل مجانية.",
                          value: _greatOffers,
                          onChanged: (v) => setState(() => _greatOffers = v),
                        ),
                        const SizedBox(height: 12),
                        _buildSwitchRow(
                          title: "أجواء المجتمع",
                          subtitle: "لقاءات محلية ورحلات جماعية.",
                          value: _communityVibes,
                          onChanged: (v) => setState(() => _communityVibes = v),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(20),
              child: SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton(
                  onPressed: () async {
                    await _saveSettings();
                    if (context.mounted) {
                      Navigator.pop(context);
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                            content: Text("تم حفظ التغييرات بنجاح",
                                style: TextStyle(fontFamily: "Norsal"))),
                      );
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF26A9E0),
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  child: const Text(
                    "حفظ التغييرات",
                    style: TextStyle(
                      fontFamily: 'Norsal',
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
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

  Widget _buildSettingsCard({required List<Widget> children}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFF8F8F8),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: children,
      ),
    );
  }

  Widget _buildSwitchRow({
    required String title,
    required String subtitle,
    required bool value,
    required ValueChanged<bool> onChanged,
    String? tag,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 32,
                    height: 32,
                    alignment: Alignment.center,
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.gpp_good_outlined,
                        size: 18, color: Color(0xFF8286AB)),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    title,
                    style: const TextStyle(
                      fontFamily: 'Norsal',
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                  if (tag != null) ...[
                    const SizedBox(width: 8),
                    Container(
                      width: 50,
                      height: 20,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        tag,
                        style: const TextStyle(
                          fontFamily: 'Norsal',
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF26A9E0),
                          height: 1.2,
                        ),
                      ),
                    ),
                  ],
                ],
              ),
              const SizedBox(height: 4),
              Padding(
                padding: const EdgeInsets.only(right: 40),
                child: Text(
                  subtitle,
                  style: const TextStyle(
                    fontFamily: 'Norsal',
                    fontSize: 11,
                    color: Color(0xFF8286AB),
                    height: 1.4,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 10),
        SizedBox(
          height: 30,
          child: Transform.scale(
            scale: 0.8,
            child: Switch(
              value: value,
              onChanged: onChanged,
              activeColor: Colors.white,
              activeTrackColor: const Color(0xFF26A9E0),
              inactiveThumbColor: const Color(0xFFBDBDBD),
              inactiveTrackColor: Colors.white,
              trackOutlineColor: MaterialStateProperty.resolveWith<Color?>(
                  (Set<MaterialState> states) {
                if (states.contains(MaterialState.selected)) {
                  return Colors.transparent;
                }
                return const Color(0xFFE0E0E0);
              }),
              trackOutlineWidth: MaterialStateProperty.all(1.5),
            ),
          ),
        ),
      ],
    );
  }
}
