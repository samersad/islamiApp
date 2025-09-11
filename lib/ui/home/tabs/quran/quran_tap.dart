import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:islami_app/ui/home/tabs/quran/quran_resourses.dart';
import 'package:islami_app/ui/home/tabs/quran/soura_item.dart';
import 'package:islami_app/ui/home/tabs/quran/sura_details/sora_details.dart';
import 'package:islami_app/utils/app_assets.dart';
import 'package:islami_app/utils/app_colors.dart';
import 'package:islami_app/utils/app_routes.dart';
import 'package:islami_app/utils/app_styles.dart';
import 'package:islami_app/utils/app_theme.dart';

class QuranTap extends StatelessWidget {
  const QuranTap ({super.key});

  @override
  Widget build(BuildContext context) {
    var height=MediaQuery.of(context).size.height;
    var width=MediaQuery.of(context).size.width;
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: width*0.06),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextField(style: AppStyles.bold16white,
              cursorColor: AppColors.primaryColor,
              decoration:
            InputDecoration(
              enabledBorder: builtTextFieldBorder(),
              focusedBorder: builtTextFieldBorder(),
              prefixIcon:  Image.asset(AppAssets.iconSearch),
              hintText: 'Sura Name',
              hintStyle: AppStyles.bold16white,

             // labelText: 'Sura Name',labelStyle: AppStyles.bold16white

      )),
          SizedBox(height: height*0.02,),
          Text('Most Recently',style: AppStyles.bold16white),
           SizedBox(height: height*0.02),
            SizedBox(
           height: height*0.16,
           child: ListView.separated(scrollDirection: Axis.horizontal,
               itemBuilder:
               (context, index) {
                 return Container(
                    padding: EdgeInsets.symmetric(horizontal: width*0.02),
                   decoration: BoxDecoration(
                     borderRadius: BorderRadius.circular(20),
                     color: AppColors.primaryColor
                   ),
                   child: Row(
                 //    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                     children: [
                       Column(
                         mainAxisAlignment: MainAxisAlignment.center,
                         crossAxisAlignment: CrossAxisAlignment.start,
                         children: [
                           Text('Al-Anbiya',style: AppStyles.bold24black),
                           Text('الأنبياء',style:AppStyles.bold24black ),
                           Text('112 Verses',style: AppStyles.bold14black),
                         ],
                       ),
                       Image.asset(AppAssets.listViewQ)
                     ],
                   ),
                 );
               }
               , separatorBuilder: (context, index) {
             return SizedBox(width: width*0.03,);
               }
               , itemCount: 10
           ),
         ),
          SizedBox(height: height*0.02),
          Text("Suras List",style: AppStyles.bold16white,),
          Expanded(child: ListView.separated(
            padding: EdgeInsets.zero,
              itemBuilder: (context, index) {
            return InkWell(
              onTap: () {
                Navigator.of(context).pushNamed(AppRoutes.soraDetailsRouteName,
                    arguments: index);
              },
                child: SouraItem(index: index,));
          }
              , separatorBuilder:(context, index) {
                return Divider(
                  color: AppColors.whiteColor,
                  endIndent: width*0.10,
                  indent: width*0.10,
                );
              }
              , itemCount: QuranResourse.englishQuranSuraList.length
          ))

        ],
      ),
    );
  }
  OutlineInputBorder builtTextFieldBorder(){
    return OutlineInputBorder(borderRadius: BorderRadius.circular(16),
      borderSide: BorderSide(color:AppColors.primaryColor,width: 2),);
  }
}
