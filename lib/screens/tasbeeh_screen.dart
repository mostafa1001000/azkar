import 'package:flutter/material.dart';
class TasbeehScreen extends StatefulWidget {
  @override
  _TasbeehScreenState createState() => _TasbeehScreenState();
}
class _TasbeehScreenState extends State<TasbeehScreen> {
  int count = 0;
  int total = 0;
  String currentDhikr = 'سبحان الله';
  List<String> azkar = ['سبحان الله', 'الحمد لله', 'الله أكبر', 'لا إله إلا الله', 'أستغفر الله'];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('السبحة'), backgroundColor: Color(0xFF4A148C)),
      body: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
        Text('الذكر الحالي', style: TextStyle(fontSize: 20)),
        SizedBox(height: 10),
        Wrap(spacing: 8, children: azkar.map((a) => ChoiceChip(label: Text(a), selected: currentDhikr == a, onSelected: (_) { setState(() { currentDhikr = a; count = 0; }); })).toList()),
        SizedBox(height: 30),
        Text(currentDhikr, style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Color(0xFF4A148C))),
        SizedBox(height: 20),
        CircleAvatar(radius: 90, backgroundColor: Color(0xFF6A1B9A), child: Text('$count', style: TextStyle(fontSize: 60, color: Colors.white, fontWeight: FontWeight.bold))),
        SizedBox(height: 20),
        Text('المجموع: $total', style: TextStyle(fontSize: 20)),
        SizedBox(height: 20),
        ElevatedButton(onPressed: () { setState(() { count++; total++; }); }, style: ElevatedButton.styleFrom(backgroundColor: Color(0xFF6A1B9A), padding: EdgeInsets.symmetric(horizontal: 60, vertical: 16)), child: Text('اضغط للتسبيح', style: TextStyle(fontSize: 20, color: Colors.white))),
        SizedBox(height: 10),
        TextButton(onPressed: () { setState(() { count = 0; total = 0; }); }, child: Text('تصفير', style: TextStyle(fontSize: 18))),
      ]),
    );
  }
}
