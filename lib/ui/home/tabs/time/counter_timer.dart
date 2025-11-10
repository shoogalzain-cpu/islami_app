import 'dart:async';

import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:islami_app/utils/app_colors.dart';
import 'package:islami_app/utils/app_styles.dart';

class CountDownTimer extends StatefulWidget {
  Duration timeRemaining;
  void Function() getPrayingdate;
  void Function() playAdhan;
  void Function() stopAdhan;

  CountDownTimer({
    super.key,
    required this.timeRemaining,
    required this.getPrayingdate,
    required this.playAdhan,
    required this.stopAdhan,
  });

  @override
  State<CountDownTimer> createState() => _CountDownTimerState();
}

class _CountDownTimerState extends State<CountDownTimer> {
  late Timer timer;
  bool isMuted = false;

  String _formatDuration() {
    String hours = widget.timeRemaining.inHours.toString().padLeft(2, '0');
    String minutes = widget.timeRemaining.inMinutes
        .remainder(60)
        .toString()
        .padLeft(2, '0');
    String seconds = widget.timeRemaining.inSeconds
        .remainder(60)
        .toString()
        .padLeft(2, '0');
    return '$hours:$minutes:$seconds';
  }

  @override
  void initState() {
    // TODO: implement initState
    timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        if (widget.timeRemaining.inSeconds > 0) {
          widget.timeRemaining -= const Duration(seconds: 1);
        } else {
          timer.cancel();
          widget.getPrayingdate();
          widget.playAdhan();
        }
      });
    });
    super.initState();
  }

  @override
  void dispose() {
    // TODO: implement dispose
    timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        const Spacer(flex: 2),
        const Text('Next Pray', style: TextStyle(color: AppColors.blackColor)),
        AutoSizeText(
          widget.timeRemaining.toString(),
          style: AppStyles.bold16Black,
        ),
        const Spacer(),
        IconButton(
          onPressed: () {
            setState(() {
              isMuted = !isMuted;
              if (isMuted) {
                widget.stopAdhan();
              }
            });
          },
          icon: Icon(
            isMuted ? CupertinoIcons.volume_off : CupertinoIcons.volume_off,
            size: 25,
          ),
        ),
        const Spacer(),
      ],
    );
  }
}
