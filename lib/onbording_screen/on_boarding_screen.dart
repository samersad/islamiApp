import 'package:flutter/material.dart';
import 'package:introduction_screen/introduction_screen.dart';
import 'package:islami_app/utils/app_assets.dart';
import 'package:islami_app/utils/app_colors.dart';
import 'package:islami_app/utils/app_routes.dart';
import 'package:islami_app/utils/app_styles.dart';

class OnBoardingScreen extends StatelessWidget {
  const OnBoardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return IntroductionScreen(
      globalBackgroundColor: AppColors.balckBgColor,
      pages: [
        builtPageView(text: "Welcome To Islmi App", image: AppAssets.intro1,padding: 100),
        builtPageView(text: "Welcome To Islami", image: AppAssets.intro2
        ,text2: "We Are Very Excited To Have You In Our Community"),
        builtPageView(text: "Reading the Quran", image: AppAssets.intro3
        ,text2: "Read, and your Lord is the Most Generous"),
        builtPageView(text: "Bearish", image: AppAssets.intro4,
        text2: "Praise the name of your Lord, the Most High"),
        builtPageView(text: "Holy Quran Radio",image: AppAssets.intro5,text2:
        "You can listen to the Holy Quran Radio through the application for free and easily")
      ],
      onDone: () {
        Navigator.of(context).pushReplacementNamed(AppRoutes.homeRouteName);
      },
      showBackButton: true,
      next:  Text("Next",
          style: AppStyles.bold16primary),
      back: Text("Back",
          style:AppStyles.bold16primary ),
      done:  Text("Finish",
          style: AppStyles.bold16primary),
      dotsDecorator: DotsDecorator(
        size: const Size(7, 7),
        color: Colors.grey,
        activeSize: const Size(20, 10),
        activeColor: AppColors.primaryColor,
        activeShape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
      ),
    );
  }

  PageViewModel builtPageView({required String text, required String image,String text2="",double padding=20}) {
    return PageViewModel(
      titleWidget: Padding(
        padding: const EdgeInsets.symmetric(vertical: 40.0),
        child: Image.asset(AppAssets.logo),
      ),
      bodyWidget: Column(
        children: [
          Image.asset(image,),
          SizedBox(height: padding),
          Text(
            text,
            textAlign: TextAlign.center,
            style: AppStyles.bold24primary,
          ),
          SizedBox(height: 25,),
          Text(
            text2,
            textAlign: TextAlign.center,
            style: AppStyles.bold20primary,
          )
        ],
      ),
    );
  }
}
