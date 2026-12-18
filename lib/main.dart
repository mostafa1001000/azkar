import 'package:flutter/material.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'screens/splash_screen.dart';
void main() {
  WidgetsFlutterBinding.ensureInitialized();
  MobileAds.instance.initialize();
  runApp(SadaqaApp());
}
class SadaqaApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'أذكار',
      theme: ThemeData(
        primaryColor: Color(0xFF6A1B9A),
        scaffoldBackgroundColor: Color(0xFFF3E5F5),
      ),
      home: SplashScreen(),
    );
  }
}
