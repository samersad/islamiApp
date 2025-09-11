import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:islami_app/utils/app_assets.dart';
import 'package:islami_app/utils/app_colors.dart';
import 'package:islami_app/utils/app_routes.dart';
import 'package:islami_app/utils/app_styles.dart';

import '../../../../model/hadeeth.dart';

class HadethItem extends StatefulWidget {
  final int index;

     HadethItem({super.key,required this.index, });

  @override
  State<HadethItem> createState() => _HadethItemState();
}

class _HadethItemState extends State<HadethItem> {
   Hadeeth? hadeth;
  @override
  void initState(){
    super.initState();
    loadHadethFille();

  }
  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height ;
    var width = MediaQuery.of(context).size.width;
    return InkWell(
      onTap: () {
        Navigator.of(context).pushNamed(AppRoutes.hadethDetailsRouteName,arguments: hadeth);
      },
      child: Container(
        padding: EdgeInsets.only(top: height*0.04),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          color: AppColors.primaryColor,
          image: DecorationImage(
           image: AssetImage(AppAssets.group_hadeth,),fit: BoxFit.fill)),
       child: hadeth==null?
          const Center(child: CircularProgressIndicator(color: AppColors.balckBgColor,),)
           :
       Column(
         children: [
           Text(hadeth?.title??'',style: AppStyles.bold24black,),
           SizedBox(height: height*0.04,),
           Expanded(child: SingleChildScrollView(child: Padding(
             padding:  EdgeInsets.symmetric(horizontal: width*0.02),
             child: Text(hadeth?.content??"",style: AppStyles.bold16balck,
             textAlign: TextAlign.center,),
           ))),
           SizedBox(height: height*0.1,),

         ],
       ),
      ),
    );
  }

  void loadHadethFille() async {
   String fileContent= await rootBundle.loadString("assets/files/hadeeth/h${widget.index}.txt");
   int fileLinesIndex=fileContent.indexOf("\n");
  String title=fileContent.substring(0,fileLinesIndex);
  String content=fileContent.substring(fileLinesIndex+1);
   //List<String>hadethLines= fileContent.split("\n");
   hadeth=Hadeeth(title: title, content: content);
   setState(() {
   });
  // for(int i=0;i<hadethLines.length;i++){
   //  String title=hadethLines[0];
   // hadethLines.removeAt(0);
 //    String content=hadethLines[i];}
  }
}
