import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:islami_app/ui/home/tabs/quran/quran_resourses.dart';
import 'package:islami_app/ui/home/tabs/quran/sura_details/sura_content.dart';
import 'package:islami_app/ui/home/tabs/quran/sura_details1/sura_content1.dart';
import 'package:islami_app/utils/app_assets.dart';
import 'package:islami_app/utils/app_colors.dart';
import 'package:islami_app/utils/app_styles.dart';
import 'package:islami_app/utils/app_theme.dart';

import '../../../../../utils/app_routes.dart';

class SoraDetails1 extends StatefulWidget {
   SoraDetails1({super.key});

  @override
  State<SoraDetails1> createState() => _SoraDetailsState();
}

class _SoraDetailsState extends State<SoraDetails1> {

  String suraContent="";


  @override
  Widget build(BuildContext context) {
    var height=MediaQuery.of(context).size.height;
    var width=MediaQuery.of(context).size.width;
    var index=ModalRoute.of(context)?.settings.arguments as int;
    if ( suraContent.isEmpty) {
      loadSuraFile(index);
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(QuranResourse.englishQuranSuraList[index],
        style: AppStyles.bold20primary,
        ),


      ),
      body: Stack(
        children: [
          Container(
          color: AppColors.balckBgColor,
              child: Image.asset(AppAssets.group_details)),
          Padding(
            padding: EdgeInsets.symmetric(vertical: height*0.04),
            child: Column(
              children: [
                Text(QuranResourse.arabicQuranSuraList[index],style: AppStyles.bold24primary,),
                SizedBox(height: height*0.03),
                suraContent.isEmpty?
                Center(
                    child: CircularProgressIndicator(color: AppColors.primaryColor,))
                    :
                Expanded(
                  child: SingleChildScrollView(child: SuraContent1(content: suraContent,))
    ),
                SizedBox(height: height*0.09,)
              ],
            ),
          )

        ],
      ),
    );

  }

  Future<void> loadSuraFile(int index) async {
  String fileContent= await rootBundle.loadString('assets/files/quran/${index+1}.txt');
  List  <String> suraLines =fileContent.split('\n');
  for(int i =0;i<suraLines.length;i++){
    suraLines[i]+="[${i+1}]";
  }
  suraContent=suraLines.join();
  setState(() {

  });
  }
}
