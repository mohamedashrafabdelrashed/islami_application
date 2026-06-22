import 'package:flutter/material.dart';
import 'package:islamy/core/themes/image/images.dart';

class SebhaScreen extends StatefulWidget {
  const SebhaScreen({super.key});

  @override
  State<SebhaScreen> createState() => _SebhaScreenState();
}

class _SebhaScreenState extends State<SebhaScreen> {
  double anglee = 0.0;
  int sebhaCount = 0;
  int textcount = 0;
  List<String> tasbeehList = [
    "سُبْحَانَ اللَّهِ",
    "الْحَمْدُ لِلَّهِ",
    "اللَّهُ أَكْبَرُ",
    "لَا إِلٰهَ إِلَّا اللَّهُ",
    "أَسْتَغْفِرُ اللَّهَ",
  ];

  @override
  Widget build(BuildContext context) {
    var x = MediaQuery.of(context).size.width;
    var theme = Theme.of(context);
    return SizedBox(
      height: double.infinity,
      width: double.infinity,
      child: Stack(
        children: [
          Positioned.fill(
            child: Image.asset("assets/layout/images/sebha_bg.png"),
          ),
          Positioned(
            child: Image.asset(AppImage().home_logo),
            top: 30,
            height: 171,
            left: 50,
            width: 291,
          ),
          Positioned(
            child: Text(
              "سَبِّحِ اسْمَ رَبِّكَ الأعلى ",
              style: theme.textTheme.bodyLarge!.copyWith(fontSize: 32),
            ),
            top: 217,
            left: 80,
            width: 316,
            height: 67,
          ),
          Positioned(
            child: Image.asset("assets/layout/images/Mask group.png"),
            top: 288,
            width: 73,
            left: 200,
            height: 86,
          ),
          Positioned(
            child: Transform.rotate(
              angle: this.anglee, // in radians
              child: Image.asset(
                "assets/layout/images/SebhaBody 1.png",
                width: 379,
                height: 320,
              ),
            ),
            top: 359,
            width: 379,
            left: 8,
            height: 361,
          ),
          Positioned(
            top: 500,
            width: 379,
            left: x * 0.03,
            height: 361,
            child: GestureDetector(
              onTap: () {
                anglee += 0.1;
                if (sebhaCount < 33) {
                  sebhaCount += 1;
                } else {
                  sebhaCount = 0;
                  if (textcount < 4) {
                    textcount++;
                  } else
                    textcount = 0;
                }

                setState(() {});
              },
              child: Center(
                child: Column(
                  children: [
                    Text(
                      tasbeehList[textcount],
                      style: TextStyle(
                        fontSize: 36,
                        fontWeight: FontWeight(700),
                      ),
                    ),
                    Text(
                      sebhaCount.toString(),
                      style: TextStyle(
                        fontSize: 36,
                        fontWeight: FontWeight(700),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

extension size on num {
  double h(BuildContext context) {
    double number = this / 100;
    return MediaQuery.of(context).size.height * number;
  }

  double w(BuildContext context) {
    double number = this / 100;
    return MediaQuery.of(context).size.width * number;
  }
}
