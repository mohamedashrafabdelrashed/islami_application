import 'package:flutter/material.dart';
import 'package:islamy/core/themes/colors/app_color.dart';
import 'package:islamy/core/themes/image/images.dart';
import 'package:islamy/core/widgets/position_widget.dart';
import 'package:islamy/model/onboarding/OnBoardingClass.dart';

import 'package:islamy/screens/layout/layout_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class OnBoarding extends StatefulWidget {
  const OnBoarding({super.key});
  static const String routeName = 'onboarding';
  @override
  State<OnBoarding> createState() => _OnBoardingState();
}

class _OnBoardingState extends State<OnBoarding> {
  PageController controller = PageController();
  int currentIndex = 0;
  bool isarbiic = false;
  List<OnBoardList> onboardingImages = [
    OnBoardList(
      imagePath: 'assets/onboarding/Group.png',
      title: 'Chose Language',
      inarabic: 'اختر اللغة',
    ),
    OnBoardList(
      imagePath: 'assets/onboarding/kabba 1.png',
      title: 'Welcome To Islami',
      title1: 'We Are Very Excited To Have You In Our Community',
      inarabic1: 'نحن سعداء جداً بأنك انضمت إلى مجتمعنا',
      inarabic: 'مرحبا بك في إسلامي',
    ),
    OnBoardList(
      imagePath: 'assets/onboarding/welcome 1.png',
      title: 'Reading the Quran',
      title1: "Read, and your Lord is the Most Generous",
      inarabic: "'اقرأ وربك هو الأكرم'",
      inarabic1: "قراءة القرآن",
    ),
    OnBoardList(
      imagePath: 'assets/onboarding/bearish 1.png',
      title: 'Bearish',
      title1: 'Praise the name of your Lord, the Most High',
      inarabic1: "'سبح اسم ربك، الأعلى'",
      inarabic: 'سبحة',
    ),
    OnBoardList(
      imagePath: 'assets/onboarding/radio 1.png',
      title: 'Holy Quran Radio',
      title1:
          'You can listen to the Holy Quran Radio through the application for free and easily',
      inarabic1:
          'يمكنك الاستماع إلى راديو القرآن الكريم من خلال التطبيق مجاناً و بسهولة',
      inarabic: 'راديو القرآن',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: Container(color: AppColor.BackgroundColor),
          ),
          PositionWidget(
            widget: Image.asset(AppImage().mosque),
            Width: 291,
            Height: 151,
            top: 57,
            left: 50,
          ),
          PositionWidget(
            widget: Image.asset(AppImage().islami),
            Width: 166,
            Height: 96,
            top: 95,
            left: 120,
          ),
          PositionWidget(
            widget: PageView.builder(
              itemCount: onboardingImages.length,
              controller: controller,
              physics: NeverScrollableScrollPhysics(),
              onPageChanged: (index) {
                setState(() {
                  currentIndex = index;
                });
              },
              itemBuilder: (context, index) {
                return Container(
                  width: 390,
                  height: 500,
                  margin: EdgeInsets.symmetric(horizontal: 50),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset(
                        onboardingImages[index].imagePath,
                        height: 300.25,
                      ),
                      SizedBox(height: 20),
                      Text(
                        isarbiic == true
                            ? onboardingImages[index].inarabic
                            : onboardingImages[index].title,
                        style: TextStyle(
                          fontSize: 24,
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                        textDirection: isarbiic == true
                            ? TextDirection.rtl
                            : TextDirection.ltr,
                      ),
                      SizedBox(height: 10),
                      Text(
                        isarbiic == true
                            ? onboardingImages[index].inarabic1 ?? ''
                            : onboardingImages[index].title1 ?? '',
                        textAlign: TextAlign.center,
                        textDirection: isarbiic == true
                            ? TextDirection.rtl
                            : TextDirection.ltr,
                        style: TextStyle(fontSize: 16, color: Colors.grey),
                      ),
                    ],
                  ),
                );
              },
            ),
            Width: 390,
            Height: 500,
            top: 230,
            left: 0,
          ),
          if (currentIndex == 0)
            PositionWidget(
              Height: 44,
              Width: 123,
              top: 650,
              left: 152,
              widget: Container(
                decoration: BoxDecoration(
                  border: Border.all(color: Color(0xFFe2be7f)),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          isarbiic = true;
                        });
                      },
                      child: Container(
                        height: 42,
                        decoration: BoxDecoration(
                          color: isarbiic ? Color(0xffe2be7f) : null,
                          borderRadius: BorderRadius.circular(10),
                        ),

                        child: CircleAvatar(
                          radius: 30,
                          backgroundImage: AssetImage(
                            "assets/onboarding/egypt.jpg",
                          ),
                        ),
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          isarbiic = false;
                        });
                      },
                      child: Container(
                        height: 42,
                        decoration: BoxDecoration(
                          color: !isarbiic ? Color(0xffe2be7f) : null,
                          borderRadius: BorderRadius.circular(10),
                        ),

                        child: CircleAvatar(
                          radius: 30,
                          backgroundImage: AssetImage(
                            "assets/onboarding/britsh.jpg",
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          if (currentIndex != 0)
            PositionWidget(
              widget: TextButton(
                onPressed: () {
                  controller.previousPage(
                    duration: Duration(microseconds: 500),
                    curve: Curves.fastOutSlowIn,
                  );
                },
                child: Text(
                  'Back',
                  style: TextStyle(fontSize: 16, color: AppColor.coffeColor),
                ),
              ),
              Width: 90,
              Height: 40,
              top: 760,
              left: 25,
            ),
          currentIndex < onboardingImages.length - 1
              ? PositionWidget(
                  widget: TextButton(
                    onPressed: () {
                      controller.nextPage(
                        duration: Duration(milliseconds: 120),
                        curve: Curves.fastOutSlowIn,
                      );
                      print(
                        currentIndex == 4 ? 'start' : currentIndex.toString(),
                      );
                    },
                    child: Text(
                      'Next',
                      style: TextStyle(fontSize: 16, color: AppColor.coffeColor),
                    ),
                  ),
                  Width: 90,
                  Height: 40,
                  top: 760,
                  left: 290,
                )
              : PositionWidget(
                  widget: TextButton(
                    onPressed: () async {
                      SharedPreferences prefs =
                          await SharedPreferences.getInstance();

                      await prefs.setBool("onBoarding", true);
                      prefs.getBool("onBoarding");
                      Navigator.pushReplacementNamed(context, layout_screen.routeName);
                    },
                    child: Text(
                      'Finish',
                      style: TextStyle(fontSize: 16, color: AppColor.coffeColor),
                    ),
                  ),
                  Width: 90,
                  Height: 40,
                  top: 760,
                  left: 290,
                ),
          PositionWidget(
            widget: SmoothPageIndicator(
              controller: controller,
              count: onboardingImages.length,
              effect: ExpandingDotsEffect(
                activeDotColor: Color(0xFFe2be7f),
                dotColor: Colors.white,
                dotHeight: 10,
                dotWidth: 10,
                spacing: 10,
              ),
            ),
            Width: 115,
            Height: 40,
            top: 760,
            left: 145,
          ),
        ],
      ),
    );
  }
}
