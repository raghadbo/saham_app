import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:saham_app/features/profile/presentation/pages/main_screen.dart';
import 'package:saham_app/features/profile/presentation/pages/profile_screen.dart';
import 'package:saham_app/features/home_map/presentation/pages/user_map_screen.dart';

import 'app/presentation/pages/welcome_page.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  static void setLocale(BuildContext context, Locale newLocale) {
    _MyAppState? state = context.findAncestorStateOfType<_MyAppState>();
    state?.setLocale(newLocale);
  }

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  Locale _locale = const Locale('ar');

  void setLocale(Locale locale) {
    setState(() {
      _locale = locale;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Saham App',
      builder: (context, child) {
        return Directionality(
          textDirection: TextDirection.ltr,
          child: child!,
        );
      },
      theme: ThemeData(
        fontFamily: 'Norsal',
        useMaterial3: true,
        scaffoldBackgroundColor: Colors.white,
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF26A9E0)),
      ),
      home: const WelcomePage(),
    );
  }
}
