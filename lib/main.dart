import 'package:flutter/material.dart';
import 'package:islamy/core/themes/app_theme.dart';
import 'package:islamy/screens/layout/hadith/hadith_details.dart';
import 'package:islamy/screens/layout/layout_screen.dart';
import 'package:islamy/screens/layout/quran/quran_details.dart';
import 'package:islamy/screens/onboarding/onpoarding_screen.dart';
import 'package:islamy/screens/splash/splash_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  SharedPreferences prefs = await SharedPreferences.getInstance();

  bool seen = prefs.getBool("onBoarding") ?? false;

  runApp(MyApp(seen: seen));
}

class MyApp extends StatelessWidget {
  final bool seen;
  const MyApp({super.key, required this.seen});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: Apptheme.darkTheme,
      routes: {
        splash_screen.routeName: (context) => splash_screen(seen: seen),
        OnBoarding.routeName: (context) => OnBoarding(),
        layout_screen.routeName: (context) => layout_screen(),
        QuranDetails.routeName: (context) => QuranDetails(),
        hadithdetails.routeName:(context)=>hadithdetails()
      },
      initialRoute: splash_screen.routeName,
    );
  }
}
