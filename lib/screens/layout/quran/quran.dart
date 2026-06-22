// ignore_for_file: sized_box_for_whitespace, prefer_const_constructors_in_immutables, strict_top_level_inference, avoid_print, deprecated_member_use, sort_child_properties_last

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:islamy/core/themes/colors/app_color.dart';
import 'package:islamy/core/themes/image/images.dart';
import 'package:islamy/screens/layout/quran/widget/customRow.dart';
import 'package:islamy/screens/layout/quran/widget/textfield.dart';

class QuranScreen extends StatefulWidget {
  QuranScreen({super.key});

  @override
  State<QuranScreen> createState() => _QuranScreenState();
}

class _QuranScreenState extends State<QuranScreen> {
  final surahNamesAr = <String>[
    'الفاتحة',
    'البقرة',
    'آل عمران',
    'النساء',
    'المائدة',
    'الأنعام',
    'الأعراف',
    'الأنفال',
    'التوبة',
    'يونس',
    'هود',
    'يوسف',
    'الرعد',
    'إبراهيم',
    'الحجر',
    'النحل',
    'الإسراء',
    'الكهف',
    'مريم',
    'طه',
    'الأنبياء',
    'الحج',
    'المؤمنون',
    'النور',
    'الفرقان',
    'الشعراء',
    'النمل',
    'القصص',
    'العنكبوت',
    'الروم',
    'لقمان',
    'السجدة',
    'الأحزاب',
    'سبأ',
    'فاطر',
    'يس',
    'الصافات',
    'ص',
    'الزمر',
    'غافر',
    'فصلت',
    'الشورى',
    'الزخرف',
    'الدخان',
    'الجاثية',
    'الأحقاف',
    'محمد',
    'الفتح',
    'الحجرات',
    'ق',
    'الذاريات',
    'الطور',
    'النجم',
    'القمر',
    'الرحمن',
    'الواقعة',
    'الحديد',
    'المجادلة',
    'الحشر',
    'الممتحنة',
    'الصف',
    'الجمعة',
    'المنافقون',
    'التغابن',
    'الطلاق',
    'التحريم',
    'الملك',
    'القلم',
    'الحاقة',
    'المعارج',
    'نوح',
    'الجن',
    'المزمل',
    'المدثر',
    'القيامة',
    'الإنسان',
    'المرسلات',
    'النبأ',
    'النازعات',
    'عبس',
    'التكوير',
    'الانفطار',
    'المطففين',
    'الانشقاق',
    'البروج',
    'الطارق',
    'الأعلى',
    'الغاشية',
    'الفجر',
    'البلد',
    'الشمس',
    'الليل',
    'الضحى',
    'الشرح',
    'التين',
    'العلق',
    'القدر',
    'البينة',
    'الزلزلة',
    'العاديات',
    'القارعة',
    'التكاثر',
    'العصر',
    'الهمزة',
    'الفيل',
    'قريش',
    'الماعون',
    'الكوثر',
    'الكافرون',
    'النصر',
    'المسد',
    'الإخلاص',
    'الفلق',
    'الناس',
  ];

  final surahNamesEn = <String>[
    'Al-Fatihah',
    'Al-Baqarah',
    'Aal-Imran',
    'An-Nisa',
    'Al-Ma\'idah',
    'Al-An\'am',
    'Al-A\'raf',
    'Al-Anfal',
    'At-Tawbah',
    'Yunus',
    'Hud',
    'Yusuf',
    'Ar-Ra\'d',
    'Ibrahim',
    'Al-Hijr',
    'An-Nahl',
    'Al-Isra',
    'Al-Kahf',
    'Maryam',
    'Ta-Ha',
    'Al-Anbiya',
    'Al-Hajj',
    'Al-Mu\'minun',
    'An-Nur',
    'Al-Furqan',
    'Ash-Shu\'ara',
    'An-Naml',
    'Al-Qasas',
    'Al-Ankabut',
    'Ar-Rum',
    'Luqman',
    'As-Sajdah',
    'Al-Ahzab',
    'Saba',
    'Fatir',
    'Ya-Sin',
    'As-Saffat',
    'Sad',
    'Az-Zumar',
    'Ghafir',
    'Fussilat',
    'Ash-Shura',
    'Az-Zukhruf',
    'Ad-Dukhan',
    'Al-Jathiyah',
    'Al-Ahqaf',
    'Muhammad',
    'Al-Fath',
    'Al-Hujurat',
    'Qaf',
    'Adh-Dhariyat',
    'At-Tur',
    'An-Najm',
    'Al-Qamar',
    'Ar-Rahman',
    'Al-Waqi\'ah',
    'Al-Hadid',
    'Al-Mujadilah',
    'Al-Hashr',
    'Al-Mumtahanah',
    'As-Saff',
    'Al-Jumu\'ah',
    'Al-Munafiqun',
    'At-Taghabun',
    'At-Talaq',
    'At-Tahrim',
    'Al-Mulk',
    'Al-Qalam',
    'Al-Haqqah',
    'Al-Ma\'arij',
    'Nuh',
    'Al-Jinn',
    'Al-Muzzammil',
    'Al-Muddaththir',
    'Al-Qiyamah',
    'Al-Insan',
    'Al-Mursalat',
    'An-Naba',
    'An-Nazi\'at',
    'Abasa',
    'At-Takwir',
    'Al-Infitar',
    'Al-Mutaffifin',
    'Al-Inshiqaq',
    'Al-Buruj',
    'At-Tariq',
    'Al-A\'la',
    'Al-Ghashiyah',
    'Al-Fajr',
    'Al-Balad',
    'Ash-Shams',
    'Al-Layl',
    'Ad-Duha',
    'Ash-Sharh',
    'At-Tin',
    'Al-Alaq',
    'Al-Qadr',
    'Al-Bayyinah',
    'Az-Zalzalah',
    'Al-Adiyat',
    'Al-Qari\'ah',
    'At-Takathur',
    'Al-Asr',
    'Al-Humazah',
    'Al-Fil',
    'Quraysh',
    'Al-Ma\'un',
    'Al-Kawthar',
    'Al-Kafirun',
    'An-Nasr',
    'Al-Masad',
    'Al-Ikhlas',
    'Al-Falaq',
    'An-Nas',
  ];

  List<int> surahVerses = [
    7, // الفاتحة
    286, // البقرة
    200, // آل عمران
    176, // النساء
    120, // المائدة
    165, // الأنعام
    206, // الأعراف
    75, // الأنفال
    129, // التوبة
    109, // يونس
    123, // هود
    111, // يوسف
    43, // الرعد
    52, // إبراهيم
    99, // الحجر
    128, // النحل
    111, // الإسراء
    110, // الكهف
    98, // مريم
    135, // طه
    112, // الأنبياء
    78, // الحج
    118, // المؤمنون
    64, // النور
    77, // الفرقان
    227, // الشعراء
    93, // النمل
    88, // القصص
    69, // العنكبوت
    60, // الروم
    34, // لقمان
    30, // السجدة
    73, // الأحزاب
    54, // سبأ
    45, // فاطر
    83, // يس
    182, // الصافات
    88, // ص
    75, // الزمر
    85, // غافر
    54, // فصلت
    53, // الشورى
    89, // الزخرف
    59, // الدخان
    37, // الجاثية
    35, // الأحقاف
    38, // محمد
    29, // الفتح
    18, // الحجرات
    45, // ق
    60, // الذاريات
    49, // الطور
    62, // النجم
    55, // القمر
    78, // الرحمن
    96, // الواقعة
    29, // الحديد
    22, // المجادلة
    24, // الحشر
    13, // الممتحنة
    14, // الصف
    11, // الجمعة
    11, // المنافقون
    18, // التغابن
    12, // الطلاق
    12, // التحريم
    30, // الملك
    52, // القلم
    52, // الحاقة
    44, // المعارج
    28, // نوح
    28, // الجن
    20, // المزمل
    56, // المدثر
    40, // القيامة
    31, // الإنسان
    50, // المرسلات
    40, // النبأ
    46, // النازعات
    42, // عبس
    29, // التكوير
    19, // الانفطار
    36, // المطففين
    25, // الانشقاق
    22, // البروج
    17, // الطارق
    19, // الأعلى
    26, // الغاشية
    30, // الفجر
    20, // البلد
    15, // الشمس
    21, // الليل
    11, // الضحى
    8, // الشرح
    8, // التين
    19, // العلق
    5, // القدر
    8, // البينة
    8, // الزلزلة
    11, // العاديات
    11, // القارعة
    8, // التكاثر
    3, // العصر
    9, // الهمزة
    5, // الفيل
    4, // قريش
    7, // الماعون
    3, // الكوثر
    6, // الكافرون
    3, // النصر
    5, // المسد
    4, // الإخلاص
    5, // الفلق
    6, // الناس
  ];

  List<String> surahSearchar = <String>[];
  List<String> surahSearchen = <String>[];
  List<int> surahSearchverse = <int>[];
  List<int> surahSearchnumber = <int>[];
  List<int> surahrecentlyview = <int>[];

  Map<String, dynamic> quranData = {};
  onSearch(String q) {
    surahSearchar = [];
    surahSearchen = [];
    surahSearchverse = [];
    surahSearchnumber = [];
    surahSearchar = surahNamesAr.where((element) {
      if (element.contains(q)) {
        surahSearchen.add(surahNamesEn[surahNamesAr.indexOf(element)]);
        surahSearchverse.add(surahVerses[surahNamesAr.indexOf(element)]);
        surahSearchnumber.add(surahNamesAr.indexOf(element));
        print(surahSearchnumber);
      }
      return element.contains(q);
    }).toList();
    setState(() {});
  }

  void addtoRlist(int index) {
    print(surahrecentlyview);
    if (surahrecentlyview.contains(index)) {
      surahrecentlyview.remove(index);
      surahrecentlyview.insert(0, index);
    } else if (surahrecentlyview.length < 5) {
      surahrecentlyview.insert(0, index);
    } else if (surahrecentlyview.length == 5) {
      surahrecentlyview.removeLast();
      surahrecentlyview.insert(0, index);
    }
    
    Timer(Duration(seconds: 2), () {
      setState(() {});
    });
  }

  @override
  Widget build(BuildContext context) {
    var theme = Theme.of(context);
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10),
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xff202022).withOpacity(0.7), Color(0xff202022)],
          begin: Alignment.bottomCenter,
          end: Alignment(0, 1),
        ),
        image: DecorationImage(
          image: AssetImage(AppImage().home_bg),
          fit: BoxFit.fill,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 30),
          Center(child: Image.asset(AppImage().home_logo)),
          TextField(
            onChanged: (value) {
              onSearch(value);
            },
            style: TextStyle(color: Colors.white),
            decoration: InputDecoration(
              prefixIcon: ImageIcon(
                AssetImage("assets/layout/icons/Vector.png"),
                color: AppColor.coffeColor,
              ),
              hintText: "Sura Name",
              hintStyle: TextStyle(color: Colors.white),
              border: TextFieldBorder.style,
              focusedBorder: TextFieldBorder.style,
              enabledBorder: TextFieldBorder.style,
            ),
          ),
          SizedBox(height: 10),
          if (surahrecentlyview.isNotEmpty)
            SizedBox(
              height: 160,
              width: double.infinity,
              child: ListView.builder(
                itemBuilder: (context, index) {
                  return GestureDetector(
                    onTap: () {
                      Navigator.pushNamed(
                        context,
                        "quran_details",
                        arguments: sura_details(
                          surahNamesAr[surahrecentlyview[index]],
                          surahNamesEn[surahrecentlyview[index]],
                          surahrecentlyview[index],
                        ),
                      );
                      addtoRlist(surahrecentlyview[index]);
                    },
                    child: Container(
                      height: 150,
                      width: 283,
                      margin: EdgeInsets.all(5),
                      decoration: BoxDecoration(
                        color: AppColor.coffeColor,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Spacer(),
                              Text(
                                surahNamesEn[surahrecentlyview[index]],
                                style: theme.textTheme.bodyLarge!.copyWith(
                                  color: AppColor.black,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Spacer(),
                              Text(
                                surahNamesAr[surahrecentlyview[index]],
                                style: theme.textTheme.bodyMedium!.copyWith(
                                  color: AppColor.black,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Spacer(),
                              Text(
                                " ${surahVerses[surahrecentlyview[index]].toString()} verse",
                                style: theme.textTheme.bodySmall!.copyWith(
                                  color: AppColor.black,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Spacer(),
                            ],
                          ),
                          Image.asset(
                            "assets/layout/images/Rectangle 124.png",
                            height: 150,
                            width: 150,
                            fit: BoxFit.scaleDown,
                          ),
                        ],
                      ),
                    ),
                  );
                },
                itemCount: surahrecentlyview.length,
                scrollDirection: Axis.horizontal,
              ),
            ),
          SizedBox(height: 10),
          Text(
            "Suras List",
            style: TextStyle(color: Colors.white, fontSize: 18),
          ),
          SizedBox(height: 10),
          Expanded(
            child: ListView.separated(
              itemCount: surahSearchar.isEmpty ? 114 : surahSearchar.length,
              padding: EdgeInsets.zero,
              itemBuilder: (context, index) {
                return surahSearchar.isEmpty
                    ? Container(
                        width: double.infinity,
                        child: customsrowv(
                          nameAr: surahNamesAr[index],
                          nameEn: surahNamesEn[index],
                          verse: surahVerses[index],
                          index: index,
                          onadd: addtoRlist,
                          surahindex: surahNamesAr.indexOf(surahNamesAr[index]),
                        ),
                      )
                    : Container(
                        width: double.infinity,
                        child: customsrowv(
                          nameAr: surahSearchar[index],
                          nameEn: surahSearchen[index],
                          verse: surahSearchverse[index],
                          index: surahSearchnumber[index],
                          onadd: addtoRlist,
                          surahindex: surahNamesAr.indexOf(surahNamesAr[index]),
                        ),
                      );
              },
              separatorBuilder: (context, index) {
                return Divider(
                  color: Colors.white,
                  indent: 30,
                  endIndent: 30,
                  height: 20,
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
