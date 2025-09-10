import 'package:flutter/material.dart';
import 'package:islami_app/ui/home/tabs/hadeth/hadeth_tap.dart';
import 'package:islami_app/ui/home/tabs/quran/quran_tap.dart';
import 'package:islami_app/ui/home/tabs/radio/radio_tap.dart';
import 'package:islami_app/ui/home/tabs/sebha/sebha_tap.dart';
import 'package:islami_app/ui/home/tabs/time/time_tap.dart';
import 'package:islami_app/utils/app_colors.dart';

import '../../utils/app_assets.dart';

class HomeScreen extends StatefulWidget {

   HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selectedIndex=0;
  List<String> backgroundimages=[
    AppAssets.quranBg,
    AppAssets.hadethBg,
    AppAssets.sebhaBg,
    AppAssets.radioBg,
    AppAssets.timeBg,

  ];
  List<Widget> tabs=[
    QuranTap(),
    HadethTap(),
    SebhaTap(),
    RadioTap(),
    TimeTap(),
  ];
  @override
  Widget build(BuildContext context) {
    var height=MediaQuery.of(context).size.height;
    var width=MediaQuery.of(context).size.width;

    return Container(
      decoration: BoxDecoration(
          image: DecorationImage(image: AssetImage(backgroundimages[selectedIndex]),fit: BoxFit.fill)
      ),
      child: Scaffold(
      bottomNavigationBar:Theme(
        data: Theme.of(context).copyWith(canvasColor: AppColors.primaryColor),
        child: BottomNavigationBar(
          currentIndex: selectedIndex,
          onTap: (index) {
            selectedIndex =index;
            setState(() {
            });
          },
          //type: BottomNavigationBarType.fixed,
         // backgroundColor: AppColors.primaryColor,
            items: [
              BottomNavigationBarItem(
                  icon: builtBottomNavTap(index: 0, iconName: AppAssets.iconQuran),
                label: "Quran"
              ),
              BottomNavigationBarItem(
                  icon: builtBottomNavTap(index: 1, iconName: AppAssets.iconHadeth),
                label: "Hadeth"
              ),
              BottomNavigationBarItem(
                  icon: builtBottomNavTap(index: 2, iconName: AppAssets.iconSabha),
                label: "Sabha"
              ),
              BottomNavigationBarItem(
                  icon: builtBottomNavTap(index: 3, iconName: AppAssets.iconRadio),
                label: "Radio"
              ), BottomNavigationBarItem(
                  icon: builtBottomNavTap(index: 4, iconName: AppAssets.iconTime),
                label: "Time"
              ),


            ]
        ),
      ) ,
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: EdgeInsets.only(top: height*0.03
              ),
              child: Padding(
                padding: EdgeInsets.only(top: height*0.05),
                child: Image.asset(AppAssets.logo,height:height *0.15,width: width*0.69,),
              ),
            ),
            Expanded(child: tabs[selectedIndex])
          ],
        ),
      ),
    );
  }
  Widget builtBottomNavTap({required int index,required String iconName}){
    return selectedIndex==index ?
      Container(
        padding: const EdgeInsets.symmetric(vertical: 6,horizontal: 20),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(66),
          color: AppColors.balckBgColor
          ,
        ),
        child: ImageIcon(AssetImage( iconName))):

          ImageIcon(AssetImage( iconName)
    );

  }
  
}
