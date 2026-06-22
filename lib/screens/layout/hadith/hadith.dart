import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/services.dart';
import 'package:islamy/core/themes/image/images.dart';
import 'package:islamy/screens/layout/hadith/hadith_details.dart';
import 'package:islamy/screens/layout/hadith/model/hadithdata.dart';
import 'package:islamy/screens/layout/hadith/widget/hadeith_card.dart';

class HadithScreen extends StatefulWidget {
  HadithScreen({super.key});

  @override
  State<HadithScreen> createState() => _HadithScreenState();
}

class _HadithScreenState extends State<HadithScreen> {
  List<hadithdata> ahadith = [];
  @override
  void initState() {
    // TODO: implement initState
    WidgetsBinding.instance.addPostFrameCallback((timestamp) {
      if (ahadith.isEmpty) {
        readhadith();
      }
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    var theme = Theme.of(context);
    return Scaffold(
      body: Container(
        padding: EdgeInsets.only(top: 12),
        width: double.infinity,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/Hadeeth/hadithBG.png"),
            fit: BoxFit.cover,
          ),
        ),
        child: Column(
          children: [
            Image.asset(AppImage().home_logo),
            Expanded(
              child: CarouselSlider.builder(
                itemBuilder: (context, index, realIndex) {
                  return GestureDetector(
                    onTap: (){
                      Navigator.pushNamed(
                        context,
                        hadithdetails.routeName,
                        arguments: hadithdata(body:ahadith[index].body , title: ahadith[index].title)
                      );
                    },
                    child: hadithcard(hadithdataa: ahadith[index]),
                  );
                },

                itemCount: ahadith.length,
                options: CarouselOptions(
                  height: MediaQuery.of(context).size.height * 0.7,
                  enableInfiniteScroll: true,
                  enlargeStrategy: CenterPageEnlargeStrategy.scale,
                  pageSnapping: true,
                  enlargeCenterPage: true,
                  disableCenter: true,
                  animateToClosest: true,
                  viewportFraction: 0.8,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  readhadith() async {
    for (var i = 1; i <= 50; i++) {
      String hadith = await rootBundle.loadString(
        "assets/Hadeeth/hadeeth/h$i.txt",
      );
      List<String> fullhadith = hadith.split("\n");
      ahadith.add(
        hadithdata(title: fullhadith[0].trim(), body: fullhadith[1].trim()),
      );
    }
    setState(() {});
  }
}
