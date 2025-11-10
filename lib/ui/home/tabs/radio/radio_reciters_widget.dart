import 'package:flutter/material.dart';
import 'package:islami_app/providers/RadioManagerProvider.dart';
import 'package:islami_app/utils/app_assets.dart';
import 'package:islami_app/utils/app_colors.dart';
import 'package:islami_app/utils/app_styles.dart';
import 'package:provider/provider.dart';

class RadioRecitersWidget extends StatelessWidget {
  final String sheikName;
  final String audioUrl;

  const RadioRecitersWidget({
    super.key,
    required this.sheikName,
    required this.audioUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Consumer<RadioManagerProvider>(
      builder: (context, radioProvider, child) {
        return Container(
          padding: const EdgeInsets.all(16),
          margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            image: DecorationImage(
              image: AssetImage(
                (radioProvider.currentPlayingUrl == audioUrl &&
                        radioProvider.isPlaying)
                    ? AppAssets.soundWave
                    : AppAssets.mosque,
              ),
              fit: BoxFit.cover,
              colorFilter: ColorFilter.mode(
                AppColors.primaryColor,
                BlendMode.darken,
              ),
            ),
          ),
          child: Column(
            spacing: 15,
            children: [
              Text(sheikName, style: AppStyles.bold20Black),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  IconButton(
                    onPressed: () {
                      radioProvider.play(audioUrl);
                    },
                    icon: Icon(
                      (radioProvider.currentPlayingUrl == audioUrl)
                          ? Icons.pause
                          : Icons.play_arrow_rounded,
                      size: 35,
                    ),
                  ),

                  IconButton(
                    onPressed: () {
                      radioProvider.stop(audioUrl);
                    },
                    icon: Icon(Icons.stop, size: 35),
                  ),

                  IconButton(
                    onPressed: () {
                      radioProvider.muteAudio(
                        radioProvider.volume == 2.0 ? 0.0 : 2.0,
                        audioUrl,
                      );
                    },
                    icon: Icon(
                      (radioProvider.currentPlayingUrl == audioUrl &&
                              radioProvider.volume == 0)
                          ? Icons.volume_off
                          : Icons.volume_up,
                      size: 35,
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}
