import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:islami_app/utils/app_colors.dart';
import 'package:islami_app/utils/app_styles.dart';

class SuraContent extends StatefulWidget {
   SuraContent({super.key ,required this.content,required this.index});
    final String content;
    final int index;

  @override
  State<SuraContent> createState() => _SuraContentState();
}

class _SuraContentState extends State<SuraContent> {
   int selectedTab = -1;


   @override
  Widget build(BuildContext context) {
     bool isSelected = selectedTab != -1 && selectedTab == widget.index;


     var height=MediaQuery.of(context).size.height;
    var width=MediaQuery.of(context).size.width;
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: width*0.04),
      child: InkWell(
        onTap: () {
          setState(() {
            if(selectedTab == widget.index){
              selectedTab = -1;
            }
            else{
              selectedTab = widget.index;

            }
          });
        },
        child: Container(
          padding: EdgeInsets.symmetric(vertical: height*0.02),
          decoration: BoxDecoration(
            color: selectedTab == widget.index?
            AppColors.primaryColor:
                AppColors.balckBgColor,
            borderRadius: BorderRadius.circular(15),
            border: Border.all(color: AppColors.primaryColor,width: 1),

          ),
          child: Text(' ${widget.content}  [${widget.index+1}]',
          textDirection: TextDirection.rtl,
          textAlign: TextAlign.center,
          style: selectedTab==widget.index?
              AppStyles.bold20black:
          AppStyles.bold20primary),
        ),
      ),
    );
  }
}
