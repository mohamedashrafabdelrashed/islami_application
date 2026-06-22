import 'package:flutter/material.dart';
import 'package:islamy/core/themes/colors/app_color.dart';
import 'package:islamy/screens/layout/hadith/hadith.dart';
import 'package:islamy/screens/layout/quran/quran.dart';
import 'package:islamy/screens/layout/radio/radio.dart';
import 'package:islamy/screens/layout/sebha/sebha.dart';
import 'package:islamy/screens/layout/time/time.dart';

class layout_screen extends StatefulWidget {
  const layout_screen({super.key});
  static const String routeName = 'layout';
  @override
  State<layout_screen> createState() => _layout_screenState();
}

class _layout_screenState extends State<layout_screen> {
  int currentIndex = 0;
  List<Widget> screens = [
    QuranScreen(),
    HadithScreen(),
    SebhaScreen(),
    RadioScreen(),
    AdhanScreen(),
  ];
  @override
  Widget build(BuildContext context) {
    
    return Scaffold(
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: AppColor.coffeColor,
        fixedColor: AppColor.white,
        type: BottomNavigationBarType.fixed,
        selectedIconTheme: IconThemeData(color: AppColor.white),
        selectedLabelStyle: TextStyle(color: AppColor.white),
        showUnselectedLabels: false,
        currentIndex: currentIndex,
        onTap: (index) {
          currentIndex = index;
          setState(() {});
        },

        // showUnselectedLabels: false,
        items: [
          BottomNavigationBarItem(
            icon: Container(
              padding: EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(14),
                color: currentIndex == 0
                    ? AppColor.black.withOpacity(0.6)
                    : Colors.transparent,
              ),
              child: ImageIcon(AssetImage("assets/layout/icons/Vector.png")),
            ),
            label: "Quran",
          ),
          BottomNavigationBarItem(
            icon: Container(
              padding: EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(14),
                color: currentIndex == 1
                    ? AppColor.black.withOpacity(0.6)
                    : Colors.transparent,
              ),
              child: ImageIcon(
                AssetImage("assets/layout/icons/book-album-svgrepo-com 1.png"),
              ),
            ),
            label: "hadith",
          ),
          BottomNavigationBarItem(
            icon: Container(
              padding: EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(14),
                color: currentIndex == 2
                    ? AppColor.black.withOpacity(0.6)
                    : Colors.transparent,
              ),
              child: ImageIcon(
                AssetImage(
                  "assets/layout/icons/necklace-islam-svgrepo-com 1.png",
                ),
              ),
            ),

            label: "sebha",
          ),
          BottomNavigationBarItem(
            icon: Container(
              padding: EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(14),
                color: currentIndex == 3
                    ? AppColor.black.withOpacity(0.6)
                    : Colors.transparent,
              ),
              child: ImageIcon(
                AssetImage("assets/layout/icons/radio-svgrepo-com 1.png"),
              ),
            ),
            label: "Radio",
          ),
          BottomNavigationBarItem(
            icon: Container(
              padding: EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(14),
                color: currentIndex == 4
                    ? AppColor.black.withOpacity(0.6)
                    : Colors.transparent,
              ),
              child: ImageIcon(
                AssetImage("assets/layout/icons/Vector (1).png"),
              ),
            ),
            label: "Time",
          ),
        ],
      ),
      body: screens[currentIndex],
    );
  }
}
