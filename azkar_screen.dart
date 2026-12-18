import 'package:flutter/material.dart';
import '../services/ad_service.dart';
class AzkarScreen extends StatelessWidget {
  final List<Map<String,String>> azkar = [
    {'title': 'أذكار الصباح', 'text': 'أصبحنا وأصبح الملك لله، والحمد لله، لا إله إلا الله وحده لا شريك له، له الملك وله الحمد وهو على كل شيء قدير.\n\nسبحان الله وبحمده، عدد خلقه ورضا نفسه وزنة عرشه ومداد كلماته (3 مرات)\n\nأعوذ بكلمات الله التامات من شر ما خلق (3 مرات)\n\nبسم الله الذي لا يضر مع اسمه شيء في الأرض ولا في السماء وهو السميع العليم (3 مرات)'},
    {'title': 'أذكار المساء', 'text': 'أمسينا وأمسى الملك لله، والحمد لله، لا إله إلا الله وحده لا شريك له، له الملك وله الحمد وهو على كل شيء قدير.\n\nسبحان الله وبحمده، عدد خلقه ورضا نفسه وزنة عرشه ومداد كلماته (3 مرات)\n\nأعوذ بكلمات الله التامات من شر ما خلق (3 مرات)'},
    {'title': 'أذكار النوم', 'text': 'باسمك اللهم أموت وأحيا.\n\nاللهم قني عذابك يوم تبعث عبادك.\n\nآية الكرسي: الله لا إله إلا هو الحي القيوم...'},
    {'title': 'أذكار بعد الصلاة', 'text': 'أستغفر الله (3 مرات) اللهم أنت السلام ومنك السلام تباركت يا ذا الجلال والإكرام.\n\nسبحان الله (33) الحمد لله (33) الله أكبر (33) لا إله إلا الله وحده لا شريك له...'},
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('الأذكار'), backgroundColor: Color(0xFF4A148C)),
      body: Column(children: [
        Expanded(child: ListView.builder(itemCount: azkar.length, itemBuilder: (c,i){
          return Card(margin: EdgeInsets.all(10), child: ExpansionTile(title: Text(azkar[i]['title']!, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)), children: [Padding(padding: EdgeInsets.all(16), child: Text(azkar[i]['text']!, style: TextStyle(fontSize: 17), textDirection: TextDirection.rtl))]));
        })),
        AdService.bannerAdWidget(),
      ]),
    );
  }
}
