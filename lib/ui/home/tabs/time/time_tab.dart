import 'package:auto_size_text/auto_size_text.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:islami_app/Api/api_manager.dart';
import 'package:islami_app/model/prayer_response_model.dart';
import 'package:islami_app/ui/home/tabs/time/counter_timer.dart';
import 'package:islami_app/ui/home/tabs/time/pray_item.dart';
import 'package:islami_app/utils/app_assets.dart';
import 'package:islami_app/utils/app_colors.dart';
import 'package:islami_app/utils/app_styles.dart';
import 'package:islami_app/utils/app_them.dart';
import 'package:islami_app/utils/date_formater.dart';
import 'package:just_audio/just_audio.dart';

import 'azkar_details_screen.dart';
import 'azkar_item.dart';

class TimeTab extends StatefulWidget {
  const TimeTab({super.key});

  @override
  State<TimeTab> createState() => _TimeTabState();
}

class _TimeTabState extends State<TimeTab> {
  AudioPlayer audioPlayer = AudioPlayer();

  @override
  void dispose() {
    // TODO: implement dispose
    audioPlayer.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            FutureBuilder<PrayerResponseModel>(
              future: ApiManager.getPrayingData(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (snapshot.hasError) {
                  return const Center(child: Text('Something went wrong '));
                }
                if (!snapshot.hasData) {
                  return const Center(child: Text('No data'));
                }
                PrayerResponseModel prayerModel = snapshot.data!;
                Map<String, dynamic> prayerTimes =
                    DateFormatter.sortPrayerTimes(
                      prayerModel.data.timings.toJson(),
                    );

                Map<String, Duration> nextPrayerCountDown =
                    DateFormatter.getNextPrayerCountDown(prayerTimes);

                return Container(
                  height: size.height * .35,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(40),
                    image: DecorationImage(
                      image: AssetImage(AppAssets.timeBack),
                      fit: BoxFit.fill,
                    ),
                  ),
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      Positioned(
                        top: 10,
                        left: 0,
                        right: 0,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            AutoSizeText(
                              DateFormatter.formatDateGregorin(
                                prayerModel.data.date.gregorian,
                              ),
                              style: AppThem.darkThem.textTheme.headlineLarge
                                  ?.copyWith(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 17,
                                  ),
                            ),
                            Column(
                              children: [
                                AutoSizeText(
                                  'Pray Time',
                                  style: AppThem
                                      .darkThem
                                      .textTheme
                                      .headlineLarge
                                      ?.copyWith(
                                        color: Colors.brown,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 20,
                                      ),
                                ),
                                AutoSizeText(
                                  prayerModel.data.date.gregorian.weekday.en,
                                  style: AppThem
                                      .darkThem
                                      .textTheme
                                      .headlineLarge
                                      ?.copyWith(
                                        color: Colors.black87,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 16,
                                      ),
                                ),
                              ],
                            ),
                            AutoSizeText(
                              DateFormatter.formatHijri(
                                prayerModel.data.date.hijri,
                              ),
                              style: AppThem.darkThem.textTheme.headlineLarge
                                  ?.copyWith(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 17,
                                  ),
                            ),
                          ],
                        ),
                      ),
                      CarouselSlider.builder(
                        itemCount: prayerTimes.length,
                        itemBuilder: (context, index, realIndex) {
                          return PrayItem(
                            size: size,
                            prayName: prayerTimes.keys.elementAt(index),
                            prayTime: prayerTimes.values.elementAt(index),
                          );
                        },
                        options: CarouselOptions(
                          height: size.height * .16,
                          enlargeCenterPage: true,
                          viewportFraction: .25,
                          enlargeFactor: .15,
                        ),
                      ),

                      Positioned(
                        bottom: 0,
                        left: 0,
                        right: 0,
                        child: CountDownTimer(
                          timeRemaining:
                              nextPrayerCountDown[prayerTimes.keys.first]!,
                          getPrayingdate: () {
                            setState(() {
                              prayerTimes = DateFormatter.sortPrayerTimes(
                                prayerTimes,
                              );
                              nextPrayerCountDown =
                                  DateFormatter.getNextPrayerCountDown(
                                    prayerTimes,
                                  );
                            });
                          },
                          playAdhan: () {
                            audioPlayer.setUrl(
                              'https://cdn.aladhan.com/audio/adhans/a4.mp3',
                            );
                            audioPlayer.play();
                          },
                          stopAdhan: () {
                            audioPlayer.stop();
                          },
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),

            SizedBox(height: 20),

            Row(
              children: [
                Expanded(
                  child: AzkarItem(
                    title: "Morning Azkar",
                    image: AppAssets.morningIcon,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder:
                              (context) =>
                                  AzkarDetailsScreen(type: "أذكار الصباح"),
                        ),
                      );
                    },
                  ),
                ),
                SizedBox(width: 10),
                Expanded(
                  child: AzkarItem(
                    title: "Evenin Azkar",
                    image: AppAssets.eveningIcon,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder:
                              (context) =>
                                  AzkarDetailsScreen(type: "أذكار المساء"),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
