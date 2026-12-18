import 'package:flutter/material.dart';
import '../services/ad_service.dart';
class QuranScreen extends StatelessWidget {
  final List<String> surahs = ['الفاتحة','البقرة','آل عمران','النساء','المائدة','الأنعام','الأعراف','الأنفال','التوبة','يونس','هود','يوسف','الرعد','إبراهيم','الحجر','النحل','الإسراء','الكهف','مريم','طه'];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('القرآن الكريم'), backgroundColor: Color(0xFF4A148C)),
      body: Column(children: [
        Expanded(child: ListView.builder(itemCount: surahs.length, itemBuilder: (c,i){
          return ListTile(leading: CircleAvatar(child: Text('${i+1}'), backgroundColor: Color(0xFF6A1B9A)), title: Text(surah[i], style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)), trailing: Icon(Icons.arrow_forward_ios), onTap: (){
            ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('سورة ${surahs[i]} - سيتم إضافة النص الكامل قريبا')));
          });
        })),
        AdService.bannerAdWidget(),
      ]),
    );
  }
}
