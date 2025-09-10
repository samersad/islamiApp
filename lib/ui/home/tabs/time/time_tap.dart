import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_custom_clippers/flutter_custom_clippers.dart';
import 'package:islami_app/utils/app_assets.dart';
import 'package:islami_app/utils/app_colors.dart';
import 'package:islami_app/utils/app_styles.dart';

class TimeTap extends StatefulWidget {
  const TimeTap ({super.key});

  @override
  State<TimeTap> createState() => _TimeTapState();
}

class _TimeTapState extends State<TimeTap> {
  @override
  Widget build(BuildContext context) {

    List<String> azkarList=[
      AppAssets.Azkar1,
      AppAssets.Azkar2,
      AppAssets.Azkar3,
      AppAssets.Azkar4
    ];
    List<String> textList=[
     "Evening Azkar",
     "Morning Azkar",
      "Waking Azkar",
      "Sleeping Azkar"
    ];

    List<String> titleList=[
      "Sunrise",
      "Dhuhr",
      "ASR",
      "Maghrib",
      "Isha"
    ];

    List<String> timeList=[
      "01:04",
      "01:01",
      "04:38",
      "07:57",
      "09:57"
    ];

    List<String> ampmList=[
      "PM",
      "PM",
      "PM",
      "PM",
      "PM"
    ];
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: width*0.04),
        child: Center(
          child: ClipPath(
            //clipper:WaveClipperOne(reverse: true,flip: true) ,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Container(
                  height:height* 0.35,
                  decoration: BoxDecoration(
                    color: AppColors.primaryColor,
                    borderRadius: BorderRadius.circular(40),
                  ),
                    child: Column(
                      children: [
                        Padding(
                          padding:  EdgeInsets.symmetric(horizontal:  width*0.026),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Padding(
                                padding:  EdgeInsets.symmetric(vertical:height*0.016 ),
                                child: Text("16 Jul\n 2024",style: AppStyles.bold16white,),
                              ),
                              Padding(
                                padding:  EdgeInsets.symmetric(vertical:height*0.004 ),
                                child: Column(
                                  children: [
                                    Text("Pray Time",style: AppStyles.bold20blackWithOp71),
                                    SizedBox(height:1,),
                                    Text("Tuesday",style: AppStyles.bold20blackWithOp90,),

                                  ],
                                ),
                              ),
                              Padding(
                                padding:  EdgeInsets.symmetric(vertical:height*0.016 ),
                                child: Text("16 Jul\n 2024",style: AppStyles.bold16white,),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: height*0.031),
                        Expanded(
                          child: ListView.separated(
                            scrollDirection: Axis.horizontal,
                              itemBuilder: (context, index) {
                                return builtC(title: titleList[index],time: timeList[index],ampm: ampmList[index]);
                              },
                              separatorBuilder:(context, index) {
                                return SizedBox(width: width*0.02,);
                              } ,
                              itemCount: 5),
                        ),
                        SizedBox(height: height*0.021),
                        Row(
                          children: [
                            Expanded(
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text("Next Pray", style: AppStyles.bold16balckWithOp75),
                                  Text(" - 02:32", style: AppStyles.bold16balck),
                                ],
                              ),
                            ),
                            IconButton(
                              onPressed: () {},
                              icon: Image.asset(AppAssets.timeMute, width: 30),
                            ),
                          ],
                        ),
                        SizedBox(height: height*0.021),
                      ],
                    ),
                ),
                SizedBox(height: height*0.01,),
                Text("Azkar",style: AppStyles.bold16white,),
                SizedBox(height: height*0.01,),
                Expanded(
                  child: GridView.builder(
                    padding: EdgeInsets.zero,
                    itemCount:4, gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2
                  ,childAspectRatio: 1/1,crossAxisSpacing: 20,mainAxisSpacing: 10,mainAxisExtent: 250),
                      itemBuilder: (context, index) {
                        return Container(
                          decoration: BoxDecoration(
                            color: AppColors.blackColor,
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(width: 2,color: AppColors.primaryColor)
                          ),
                          child: Column(
                            children: [
                             SizedBox(height: height*0.02,),
                              Image.asset(azkarList[index],fit: BoxFit.cover,),
                             SizedBox(height: height*0.01,),
                              Text(textList[index],style: AppStyles.bold20white,)
                            ],
                          ),
                        );
                      },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget builtC({required String title,required String time,required String ampm}){
    return InkWell(
      onTap: () {

      },
      child: Container(
        width: 104,
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            gradient:LinearGradient(colors:[AppColors.blackColor,AppColors.brown],
                begin:Alignment.topLeft,
                end: Alignment.bottomRight
            )
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Text(title,style: AppStyles.bold20white,),
            Text(time,style: AppStyles.bold32white),
            Text(ampm,style: AppStyles.bold20white),
          ],
        ),
      ),
    );
  }
}
