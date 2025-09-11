import 'package:flutter/material.dart';
import 'package:islami_app/ui/home/home_screen.dart';
import 'package:islami_app/ui/home/tabs/hadeth/hadeth_details/hadeth_details.dart';
import 'package:islami_app/ui/home/tabs/quran/sura_details/sora_details.dart';
import 'package:islami_app/ui/home/tabs/quran/sura_details1/sora_details1.dart';
import 'package:islami_app/utils/app_routes.dart';
import 'package:islami_app/utils/app_theme.dart';

import 'onbording_screen/on_boarding_screen.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const OnBoardingScreen(),
      routes: {
        AppRoutes.homeRouteName: (context) {
          return HomeScreen();
        },
        AppRoutes.soraDetailsRouteName: (context) {
          return SoraDetails();
        },
        AppRoutes.soraDetails1RouteName: (context) {
          return SoraDetails1();
        },AppRoutes.hadethDetailsRouteName: (context) {
          return Hadethdetails();
        },
      },
      darkTheme:AppTheme.darkTheme ,
      themeMode:ThemeMode.dark ,
    );
  }
}
