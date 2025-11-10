import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:islami_app/utils/app_them.dart';
import 'package:islami_app/utils/date_formater.dart';

class PrayItem extends StatelessWidget {
  const PrayItem({
    super.key,
    required this.size,
    required this.prayName,
    required this.prayTime,
  });

  final Size size;
  final String prayName;
  final String prayTime;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 80,
      height: 140,
      margin: const EdgeInsets.only(top: 20),
      decoration: const BoxDecoration(
        borderRadius: BorderRadius.all(Radius.circular(20)),
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xff202020), Color(0xffB19768)],
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          AutoSizeText(
            prayName,
            textAlign: TextAlign.center,
            style: AppThem.darkThem.textTheme.headlineLarge!.copyWith(
              color: Colors.white70,
              fontWeight: FontWeight.bold,
              fontSize: 14,
            ),
          ),
          AutoSizeText(
            TimeConverter.to12hour(prayTime),
            textAlign: TextAlign.center,
            style: AppThem.darkThem.textTheme.headlineLarge!.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 18,
            ),
          ),
        ],
      ),
    );
  }
}
