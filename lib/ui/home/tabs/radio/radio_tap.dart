import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:islami_app/utils/app_assets.dart';
import 'package:islami_app/utils/app_colors.dart';
import 'package:islami_app/utils/app_styles.dart';

class RadioTap extends StatefulWidget {
  const RadioTap({super.key});

  @override
  State<RadioTap> createState() => _RadioTapState();

}
class _RadioTapState extends State<RadioTap> {
  List<String> radioList =[
    'Radio Ibrahim Al-Akdar',
    "Radio Al-Qaria Yassen",
    "Radio Ahmed Al-trabulsi",
    "Radio Ahmed Al-trabulsi",
    "Radio Addokali Mohammad Alalim"
  ];
  List<String> recitersList = [
    'Reciter1',
    'Reciter2',
    'Reciter 3',
    'Reciter 4'
  ];

  int selectedTab = 0; // 0 => Radio , 1 => Reciters



  List<bool> isPlayingList = List.filled(10, false);
  List<bool> isMutedList = List.filled(10, false);

  @override
  Widget build(BuildContext context) {
    List<String> currentList =
    selectedTab == 0 ? radioList : recitersList;

    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: width * 0.04, vertical: 15),
      child: Column(
        children: [
          Row(
            children: [
              builtText(text: 'Radio', index: 0),
              builtText(text: 'Reciters',index: 1),
            ],
          ),
          SizedBox(height: height*0.02,),
          Expanded(
            child: ListView.separated(
              padding: EdgeInsets.zero,
              itemCount: currentList.length,
              separatorBuilder: (context, index) =>
                  SizedBox(height: height * 0.01),
              itemBuilder: (context, index) {
                return Container(
                  height: height * 0.145,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    color: AppColors.primaryColor,
                  ),
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(top: 12),
                        child: Text(
                          currentList [index],
                          style: AppStyles.bold20black,
                        ),
                      ),
                      Expanded(
                        child: Stack(
                          children: [
                            Image.asset(
                              AppAssets.maskgroup,
                              fit: BoxFit.fill,
                              width: double.infinity,
                            ),
                            Padding(
                              padding: const EdgeInsets.only(top: 18.0,left: 47),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  IconButton(
                                    onPressed: () {
                                      setState(() {
                                        isPlayingList[index] =
                                        !isPlayingList[index];
                                      });
                                    },
                                    icon: Image.asset(
                                      isPlayingList[index]
                                          ? AppAssets.Pause
                                          : AppAssets.polygon,

                                    ),
                                  ),
                                  IconButton(
                                    onPressed: () {
                                      setState(() {
                                        isMutedList[index] =
                                        !isMutedList[index];
                                      });
                                    },
                                    icon: Image.asset(
                                      isMutedList[index]
                                          ? AppAssets.mute
                                          : AppAssets.volumeHigh,

                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      )
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget builtText({required String text,required int index}) {
    return Expanded(
      child: InkWell(
        onTap: () {
          selectedTab = index;
          setState(() {
          });
        },
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 11),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            color:  selectedTab == index
          ? AppColors.primaryColor
              : AppColors.balckBgColor,
          ),
          child: Text(
            text,
            style: AppStyles.bold16white,
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }

}


