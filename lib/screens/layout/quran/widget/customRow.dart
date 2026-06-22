import 'package:flutter/material.dart';
import 'package:islamy/core/themes/image/images.dart';

class customsrowv extends StatelessWidget {
  customsrowv({
    super.key,
    required this.nameAr,
    required this.nameEn,
    required this.verse,
    required this.index,
    required this.onadd,
    required this.surahindex,
  

  });
  String nameAr;
  String nameEn;
  int index;
  int verse;
  int surahindex;
  final Function (int)  onadd;
 
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(context, "quran_details", arguments: sura_details(nameAr, nameEn, index));
        onadd(index);
      },
      child: Row(
        children: [
          Stack(
            alignment: Alignment.center,
            fit: StackFit.loose,
            children: [
              Image.asset(AppImage().surah_logo),
              Text("${index + 1}", style: TextStyle(color: Colors.white)),
            ],
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  nameEn,
                  style: TextStyle(color: Colors.white, fontSize: 24),
                ),
                Text(
                  "${verse} verses",
                  style: TextStyle(color: Colors.white),
                ),
              ],
            ),
          ),
          Spacer(),
          Text(
            nameAr,
            style: TextStyle(
              color: Colors.white,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
class sura_details {
  String nameAr;
  String nameEn;
  int index;
  List<dynamic>? ayat;
  sura_details(this.nameAr, this.nameEn, this.index, [this.ayat]);
}
