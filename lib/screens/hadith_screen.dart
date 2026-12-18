import 'package:flutter/material.dart';
import '../services/ad_service.dart';
class HadithScreen extends StatelessWidget {
  final List<Map<String,String>> hadiths = [
    {'title': 'حديث 1', 'text': 'قال رسول الله ﷺ: (إنما الأعمال بالنيات، وإنما لكل امرئ ما نوى)'},
    {'title': 'حديث 2', 'text': 'قال رسول الله ﷺ: (خيركم من تعلم القرآن وعلمه)'},
    {'title': 'حديث 3', 'text': 'قال رسول الله ﷺ: (الدين النصيحة)'},
    {'title': 'حديث 4', 'text': 'قال رسول الله ﷺ: (من كان يؤمن بالله واليوم الآخر فليقل خيرا أو ليصمت)'},
    {'title': 'حديث 5', 'text': 'قال رسول الله ﷺ: (الطهور شطر الإيمان، والحمد لله تملأ الميزان)'},
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('الأحاديث'), backgroundColor: Color(0xFF4A148C)),
      body: Column(children: [
        Expanded(child: ListView.builder(itemCount: hadiths.length, itemBuilder: (c,i){
          return Card(margin: EdgeInsets.all(10), child: ListTile(title: Text(hadiths[i]['title']!, style: TextStyle(fontWeight: FontWeight.bold)), subtitle: Text(hadiths[i]['text']!, style: TextStyle(fontSize: 16))));
        })),
        AdService.bannerAdWidget(),
      ]),
    );
  }
}
