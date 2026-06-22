import 'package:flutter/material.dart';
import 'package:islamy/core/themes/colors/app_color.dart';
import 'package:islamy/core/themes/image/images.dart';
import 'package:islamy/screens/layout/hadith/model/hadithdata.dart';

class hadithcard extends StatelessWidget {
  hadithcard({super.key, required this.hadithdataa});
  hadithdata hadithdataa;
  @override
  Widget build(BuildContext context) {
    var theme = Theme.of(context);
    return Container(
      margin: EdgeInsets.symmetric(vertical: 12,horizontal: 4),
      padding: EdgeInsets.all(8),

      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        color: AppColor.coffeColor,
      ),
      child: Column(
        children: [
          Row(
            textDirection: TextDirection.ltr,
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Image.asset(
                AppImage().quran_details_L,
                color: AppColor.black,
                height: 65,
              ),
              Expanded(
                child: Center(
                  child: Text(
                    textDirection: TextDirection.rtl,
                    hadithdataa.title,
                    style: theme.textTheme.bodySmall!.copyWith(
                      color: AppColor.black,
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              Image.asset(
                AppImage().quran_details_R,
                color: AppColor.black,
                height: 65,
              ),
            ],
          ),
          Text(
            hadithdataa.body,
            textAlign: TextAlign.right,
            textDirection: TextDirection.rtl,
            style: theme.textTheme.bodyMedium!.copyWith(color: AppColor.black),
          ),
        ],
      ),
    );
  }
}
