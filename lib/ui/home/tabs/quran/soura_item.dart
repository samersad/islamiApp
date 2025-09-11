import 'package:flutter/cupertino.dart';
import 'package:islami_app/ui/home/tabs/quran/quran_resourses.dart';
import 'package:islami_app/utils/app_assets.dart';
import 'package:islami_app/utils/app_styles.dart';

class SouraItem extends StatelessWidget {
  final int index;
  const SouraItem({super.key,required this.index});


  @override
  Widget build(BuildContext context) {
    var height=MediaQuery.of(context).size.height;
    var width=MediaQuery.of(context).size.width;
    return Row(
      children: [
        Stack(
          alignment: Alignment.center,
          children: [ 
            Image.asset(AppAssets.SuraNumber),
            Text('${index+1}',style: AppStyles.bold20white,)
          ]
        ),
        SizedBox(width: width*0.04,),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(QuranResourse.englishQuranSuraList[index],style: AppStyles.bold20white,),
            Text("${QuranResourse.versesNumberList[index]} Verses",style: AppStyles.bold14white,)
          ],
        ),
        Spacer(),
        Text(QuranResourse.arabicQuranSuraList[index],style: AppStyles.bold20white,),

      ],
    );
  }
}
