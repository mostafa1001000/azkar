import 'package:flutter/material.dart';
import 'home_screen.dart';
class SplashScreen extends StatefulWidget {
  @override
  _SplashScreenState createState() => _SplashScreenState();
}
class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(Duration(seconds: 3), () {
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => HomeScreen()));
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF4A148C),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.menu_book, size: 100, color: Color(0xFFFFD700)),
            SizedBox(height: 20),
            Text('أذكار', style: TextStyle(fontSize: 44, color: Colors.white, fontWeight: FontWeight.bold)),
            SizedBox(height: 10),
            Text('صدقة جارية على روح أبى وامى وروحى', style: TextStyle(fontSize: 20, color: Color(0xFFFFD700))),
            SizedBox(height: 10),
            Text('مصحف مجمع الملك فهد', style: TextStyle(fontSize: 16, color: Colors.white70)),
          ],
        ),
      ),
    );
  }
}
