import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:islami_app/utils/app_colors.dart';

class DotsIndicator extends StatelessWidget {
  const DotsIndicator({required this.isActive, super.key});

  final bool isActive;

  @override
  Widget build(BuildContext context) {
    Size screenSize = MediaQuery.of(context).size;
    return AnimatedContainer(
      duration: Duration(milliseconds: 300),
      height: 10,
      margin: EdgeInsets.symmetric(horizontal: screenSize.width * .01),
      width: isActive ? 20 : 10,
      decoration: BoxDecoration(
        color: isActive ? AppColors.primaryColor : Colors.grey[400],
        borderRadius: BorderRadius.circular(20),
      ),
    );
  }
}
