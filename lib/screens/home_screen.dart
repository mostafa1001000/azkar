import 'package:flutter/material.dart';
import 'azkar_screen.dart';
import 'quran_screen.dart';
import 'hadith_screen.dart';
import 'tasbeeh_screen.dart';
class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('أذكار', style: TextStyle(color: Colors.white)), backgroundColor: Color(0xFF4A148C), centerTitle: true),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: GridView.count(
          crossAxisCount: 2, crossAxisSpacing: 16, mainAxisSpacing: 16,
          children: [
            _buildCard(context, 'أذكار الصباح والمساء', Icons.wb_sunny, AzkarScreen()),
            _buildCard(context, 'القرآن الكريم', Icons.book, QuranScreen()),
            _buildCard(context, 'الأحاديث', Icons.library_books, HadithScreen()),
            _buildCard(context, 'السبحة', Icons.fingerprint, TasbeehScreen()),
          ],
        ),
      ),
    );
  }
  Widget _buildCard(BuildContext context, String title, IconData icon, Widget screen) {
    return GestureDetector(
      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => screen)),
      child: Card(
        color: Colors.white, elevation: 4, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          Icon(icon, size: 50, color: Color(0xFF6A1B9A)),
          SizedBox(height: 10),
          Text(title, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold), textAlign: TextAlign.center),
        ]),
      ),
    );
  }
}
