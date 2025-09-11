import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:islami_app/ui/home/tabs/quran/quran_resourses.dart';
import 'package:islami_app/ui/home/tabs/quran/sura_details/sura_content.dart';
import 'package:islami_app/utils/app_assets.dart';
import 'package:islami_app/utils/app_colors.dart';
import 'package:islami_app/utils/app_routes.dart';
import 'package:islami_app/utils/app_styles.dart';
import 'package:islami_app/utils/app_theme.dart';

class SoraDetails extends StatefulWidget {
   SoraDetails({super.key});

  @override
  State<SoraDetails> createState() => _SoraDetailsState();
}

class _SoraDetailsState extends State<SoraDetails> {

  List<String> verses=[];

  @override
  Widget build(BuildContext context) {
    var height=MediaQuery.of(context).size.height;
    var width=MediaQuery.of(context).size.width;
    var index=ModalRoute.of(context)?.settings.arguments as int;
    if ( verses.isEmpty) {
      loadSuraFile(index);
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(QuranResourse.englishQuranSuraList[index],
        style: AppStyles.bold20primary,
        ),
        actions: [
          IconButton(onPressed: (){
            Navigator.of(context).pushNamed(AppRoutes.soraDetailsRouteName,arguments: index,);
          }, icon: Icon(Icons.numbers)),
          IconButton(onPressed: (){
            Navigator.of(context).pushNamed(AppRoutes.soraDetails1RouteName,arguments: index,);
          }, icon: Icon(Icons.abc)),
        ],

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
                verses.isEmpty?
              Center(
                  child: CircularProgressIndicator(color: AppColors.primaryColor,))
                  :

                Text(QuranResourse.arabicQuranSuraList[index],style: AppStyles.bold24primary,),
                SizedBox(height: height*0.03),

                Expanded(
                child: ListView.separated(itemBuilder: (context, index) {
                  return SuraContent(content: verses[index],index: index,);
                }
                    , separatorBuilder:(context, index) {
                      return SizedBox(height: height*0.02,);
                    }
                    , itemCount: verses.length
                ),
              ),
                SizedBox(height: 90,)

              ],
            ),
          )

        ],
      ),
    );

  }

  Future<void> loadSuraFile(int index) async {
  String fileContent= await rootBundle.loadString('assets/files/quran/${index+1}.txt');
  List  <String> suraContent =fileContent.split('\n');
  verses=suraContent;
  setState(() {

  });
  }
}
