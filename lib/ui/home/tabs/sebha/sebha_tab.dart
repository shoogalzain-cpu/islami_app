import 'package:flutter/material.dart';
import 'package:islami_app/utils/app_assets.dart';
import 'package:islami_app/utils/app_styles.dart';

class SebhaTab extends StatefulWidget {
  const SebhaTab({super.key});

  @override
  State<SebhaTab> createState() => _SebhaTabState();
}

class _SebhaTabState extends State<SebhaTab> {
  List<String> tasbehword = ['سبحان الله', 'الحمدلله', 'الله اكبر'];
  int index = 0;
  int counter = 0;
  double angle = 1;

  @override
  Widget build(BuildContext context) {
    Size screenSize = MediaQuery.of(context).size;
    return Column(
      children: [
        Text('سبح بأسم ربك الأعلى', style: AppStyles.bold33white),
        Stack(
          alignment: Alignment.topCenter,
          children: [
            Image.asset(AppAssets.sebhaHed, height: screenSize.height * 0.15),
            Container(
              margin: EdgeInsets.only(top: screenSize.height * 0.10),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  InkWell(
                    onTap: () {
                      setState(() {
                        if (counter == 33) {
                          index = (index + 1) % tasbehword.length;
                          counter = 0;
                        } else {
                          counter++;
                        }
                        angle += 1;
                      });
                    },
                    child: Transform.rotate(
                      angle: -angle,
                      child: Image.asset(
                        AppAssets.sebhaBody,
                        height: screenSize.height * 0.40,
                      ),
                    ),
                  ),
                  Column(
                    spacing: screenSize.height * 0.02,
                    children: [
                      Text(tasbehword[index], style: AppStyles.bold33white),
                      Text('$counter', style: AppStyles.bold33white),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }
}
