import 'package:flutter/material.dart';
import 'package:islamy/core/themes/colors/app_color.dart';
import 'package:islamy/core/themes/image/images.dart';
import 'package:islamy/screens/layout/hadith/model/hadithdata.dart';

class hadithdetails extends StatelessWidget {
  const hadithdetails({super.key});
  static String routeName = "hadith_details";

  @override
  Widget build(BuildContext context) {
    var theme = Theme.of(context);
    var arg = ModalRoute.of(context)!.settings.arguments as hadithdata;
    return Scaffold(
      appBar: AppBar(),
      body: Column(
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
                arg.title,
                style: theme.textTheme.bodySmall!.copyWith(
                  color: AppColor.coffeColor,
                  
                  fontWeight: FontWeight.bold,
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Image.asset(AppImage().quran_details_R),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Center(
              child: Text(
                arg.body,
                textAlign: TextAlign.right,
                textDirection: TextDirection.rtl,
                style: theme.textTheme.bodyLarge!.copyWith(color: AppColor.coffeColor),
              ),
            ),
          ),
          Spacer(),
          Opacity(
            opacity: 0.7,
            child: Image.asset(
              "assets/layout/images/Mask group (1).png",
              height: 80,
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
