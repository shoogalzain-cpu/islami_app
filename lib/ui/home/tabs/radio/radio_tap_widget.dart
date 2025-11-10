import 'package:flutter/material.dart';
import 'package:islami_app/utils/app_colors.dart';

class RadioTapWidget extends StatelessWidget {
  final String title;
  final bool active;
  final VoidCallback onTap;

  const RadioTapWidget({
    super.key,
    required this.title,
    required this.active,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Stack(
        alignment: Alignment.center,
        children: [
          // الخلفية
          Container(
            height: 40,
            decoration: BoxDecoration(
              color: active ? AppColors.primaryColor : Colors.transparent,
              borderRadius: BorderRadius.circular(16),
            ),
          ),

          // الشريط السفلي
          if (active)
            Positioned(
              bottom: 0,
              left: 20,
              right: 20,
              child: Container(
                height: 4,
                decoration: BoxDecoration(
                  // color: AppColors.primaryColor,
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),

          // النص
          Text(
            title,
            style: TextStyle(
              color: active ? Colors.black : Colors.white,
              fontSize: 20,
            ),
          ),
        ],
      ),
    );
  }
}
