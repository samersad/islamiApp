import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:islami_app/model/hadeeth.dart';
import 'package:islami_app/ui/home/tabs/quran/quran_resourses.dart';
import 'package:islami_app/ui/home/tabs/quran/sura_details/sura_content.dart';
import 'package:islami_app/utils/app_assets.dart';
import 'package:islami_app/utils/app_colors.dart';
import 'package:islami_app/utils/app_routes.dart';
import 'package:islami_app/utils/app_styles.dart';
import 'package:islami_app/utils/app_theme.dart';

import 'hadeth_content.dart';

class Hadethdetails extends StatefulWidget {
  Hadethdetails({super.key});

  @override
  State<Hadethdetails> createState() => _SoraDetailsState();
}

class _SoraDetailsState extends State<Hadethdetails> {


  @override
  Widget build(BuildContext context) {
    var height=MediaQuery.of(context).size.height;
    var width=MediaQuery.of(context).size.width;
    Hadeeth hadeth=ModalRoute.of(context)?.settings.arguments as Hadeeth;


    return Scaffold(
      appBar: AppBar(
        title: Text("",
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
                Text(hadeth.title,style: AppStyles.bold24primary,),
                SizedBox(height: height*0.03),
                Expanded(child: SingleChildScrollView(
                  child: HadethdContent(content: hadeth.content),
                )),
                SizedBox(height: 90,)

              ],
            ),
          )

        ],
      ),
    );

  }

}
