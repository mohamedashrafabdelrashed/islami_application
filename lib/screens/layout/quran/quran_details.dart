import 'dart:async';
import 'package:flutter/material.dart';
import 'package:islamy/core/themes/colors/app_color.dart';
import 'package:islamy/core/themes/image/images.dart';
import 'package:islamy/model/quran/loadQuran.dart';
import 'package:islamy/screens/layout/quran/widget/customRow.dart';

class QuranDetails extends StatefulWidget {
  QuranDetails({super.key, this.surahNameAr, this.surahNameEn});
  static String routeName = "quran_details";
  String? surahNameAr;
  String? surahNameEn;

  @override
  State<QuranDetails> createState() => _QuranDetailsState();
}

class _QuranDetailsState extends State<QuranDetails> {
  Map<String, dynamic>? quranData;
  bool isloading = false;
  final ScrollController _controller = ScrollController();
  int currentindex = 0;

  Future<void> loadData() async {
    this.quranData = await LoadQuran.LoadData();
    print(quranData);

    setState(() {
      isloading = true;
    });
  }

  void startAutoScroll() {
    Timer.periodic(Duration(milliseconds: 800), (timer) {
      if (_controller.hasClients) {
        _controller.animateTo(
          _controller.offset + 15, // مقدار الحركة
          duration: Duration(milliseconds: 500),
          curve: Curves.easeInOutCubic,
        );
      }
    });
  }

  initState() {
    super.initState();
    loadData();
  }

  @override
  Widget build(BuildContext context) {
    var theme = Theme.of(context);
    var arg = ModalRoute.of(context)!.settings.arguments as sura_details;

    return Scaffold(
      appBar: AppBar(title: Text(arg.nameEn)),
      body: isloading == false
          ? CircularProgressIndicator()
          : Column(
              children: [
                Row(
                  textDirection: TextDirection.ltr,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Image.asset(AppImage().quran_details_L),
                    ),
                    Text(
                      "${arg.nameAr}",
                      style: theme.textTheme.bodyLarge!.copyWith(
                        color: AppColor.coffeColor,
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Image.asset(AppImage().quran_details_R),
                    ),
                  ],
                ),
                
                Expanded(
                  child: Container(
                    

                    child: ListView.builder(
                      controller: _controller,
                      itemCount: quranData![(arg.index + 1).toString()].length,
                      itemBuilder: (context, index) {
                        return Container(
                          margin: EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                          padding: EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 8,
                          ),

                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: AppColor.coffeColor,
                              width: 1,
                            ),
                          ),
                          child: Center(
                            child: Text(
                              "${quranData![(arg.index + 1).toString()][index]["text"]}﴿${index + 1}﴾",
                              textAlign: TextAlign.center,
                              textDirection: TextDirection.rtl,
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),
                Opacity(
                  
                  opacity: 0.7,
                  child: Image.asset(
                    "assets/layout/images/Mask group (1).png",
                    height: 60,
                    width: double.infinity,
                    opacity: AlwaysStoppedAnimation(0.7),
                    
                    fit: BoxFit.fill,
                  ),
                ),
              ],
            ),
    );
  }
}
