import 'package:flutter/material.dart';
import 'package:islami_app/utils/app_colors.dart';
import 'package:islami_app/utils/app_styles.dart';

class SebhaTap extends StatefulWidget {
  const SebhaTap({super.key});

  @override
  State<SebhaTap> createState() => _SebhaTapState();
}

class _SebhaTapState extends State<SebhaTap>
    with SingleTickerProviderStateMixin {
  int counter = 0;
  List<String> tasbeeh = ["سبحان الله", "الحمد لله", "الله أكبر"];
  int index = 0;

  late AnimationController _controller;
  late Animation<double> _rotation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: 400),
    );
    _rotation = Tween<double>(begin: 0, end:0.02)
        .animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));
  }

  void incrementCounter() {
    setState(() {
      counter++;
      if (counter > 33) {
        counter = 1;
        index++;
        if (index >= tasbeeh.length) {
          index = 0;
        }
      }
    });

    _controller.forward(from: 0);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size.width * 0.8;
    var width = MediaQuery.of(context).size.width;
    int beadsCount = 30;
    var height = MediaQuery.of(context).size.height;

    return Column(
      children: [
        Padding(
          padding: EdgeInsets.symmetric(vertical: height * 0.02),
          child: Text(
            "سَبِّحِ اسْمَ رَبِّكَ الأعلى",
            style: AppStyles.bold36white,
            textAlign: TextAlign.center,
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(left: 55),
          child: Image.asset("assets/images/0.png", width: 70),
        ),
        GestureDetector(
          onTap: incrementCounter,
          child: SizedBox(
            width: size,
            height: size,
            child: RotationTransition(
              turns: _rotation,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  for (int i = 0; i < beadsCount; i++)
                    Transform.rotate(
                      angle: (i * 2 * 3.14159) / beadsCount,
                      child: Align(
                        alignment: Alignment.topCenter,
                        child: Image.asset("assets/images/kora.png"),
                      ),
                    ),
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        tasbeeh[index],
                        style: AppStyles.bold36white,
                        textAlign: TextAlign.center,
                      ),
                      SizedBox(height: height * 0.01),
                      Text(
                        "$counter",
                        style: AppStyles.bold36white,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
