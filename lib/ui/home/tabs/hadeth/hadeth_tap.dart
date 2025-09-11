import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:islami_app/ui/home/tabs/hadeth/hadeth_item.dart';

class HadethTap extends StatelessWidget {
  const HadethTap ({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height ;
    var width = MediaQuery.of(context).size.width;
    return CarouselSlider(

      options: CarouselOptions(height: height*0.66,
        enlargeCenterPage: true,

      ),
      items: List.generate(50, (index) {
        return index+1;
      },).map((i) {
        return HadethItem(index: i);
      }).toList(),
    );
  }
}
