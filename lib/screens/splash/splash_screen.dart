
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:islamy/core/themes/colors/app_color.dart';


import 'package:islamy/screens/layout/layout_screen.dart';
import 'package:islamy/screens/onboarding/onpoarding_screen.dart';
import 'package:islamy/core/widgets/position_widget.dart';

class splash_screen extends StatefulWidget {
  splash_screen({super.key, required this.seen});
  final bool seen;
  
  static const String routeName = 'splash';
  

  @override
  State<splash_screen> createState() => _splash_screenState();
}

class _splash_screenState extends State<splash_screen> {
  @override
  
  initState() {
    super.initState();

   
    Future.delayed(Duration(seconds: 4), () {
      Navigator.pushReplacementNamed(
        context,
        widget.seen ? layout_screen.routeName : OnBoarding.routeName,
      );
    });
  }

  
  

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(child: Container(color: AppColor.BackgroundColor)),
          PositionWidget(
            widget: Image.asset(
              'assets/splash/23621d645e22f152c69f98db664476e93832301b.png',
            ),

            Width: 291,
            Height: 193,
            top: 57,
            left: 69,
          ),
          PositionWidget(
            widget: Image.asset(
              'assets/splash/83187d914f6edf8d91ca9ff284e65197de79abf7.png',
            ),
            Width: 88,
            Height: 313,
            left: 329,
          ),
          PositionWidget(
            widget: Image.asset('assets/splash/OBJECTS.png'),
            Width: 173.72,
            Height: 154.86,
            top: 341,
            left: 127,
          ),
          PositionWidget(
            widget: Image.asset('assets/splash/Islami.png'),
            Width: 166,
            Height: 96,
            top: 496,
            left: 131,
          ),
          PositionWidget(
            widget: Image.asset('assets/splash/Shape-04 1.png'),
            Width: 101,
            Height: 216,
            top: 604,
            left: 310,
          ),
          PositionWidget(
            widget: Image.asset(
              'assets/splash/1f2b752cc8c063976d10b36158ab582fb03b610a.png',
            ),
            Width: 87,
            Height: 187,
            top: 214,
          ),
          PositionWidget(
            widget: Text(
              'supervised by mohamed ashraf',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                foreground: Paint()
                  ..shader = LinearGradient(
                    colors: [
                      Color(0xFFC0A37C),
                      Color.fromARGB(255, 148, 126, 104),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ).createShader(Rect.fromLTWH(0, 0, 200, 70)),

                fontStyle: FontStyle.italic,
              ),
            ),
            Width: 244,
            Height: 38,
            top: 862,
            left: 93,
          ),
        ],
      ),
    );
  }
}
