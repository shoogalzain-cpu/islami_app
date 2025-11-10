import 'package:flutter/material.dart';
import 'package:islami_app/providers/most_recent_provider.dart';
import 'package:islami_app/ui/home/tabs/quran/quran_resources.dart';
import 'package:islami_app/utils/shared_pres_helper.dart';
import 'package:provider/provider.dart';
import '../../../../../utils/app_assets.dart';

import '../../../../../utils/app_colors.dart';
import '../../../../../utils/app_styles.dart';

class MostRecentlyWidget extends StatefulWidget {
  MostRecentlyWidget({super.key});

  @override
  State<MostRecentlyWidget> createState() => _MostRecentlyWidgetState();
}

class _MostRecentlyWidgetState extends State<MostRecentlyWidget> {
  late MostRecentProvider mostRecentProvider;

  @override
  void initState() {
    // todo: implement initState
    super.initState();
    //todo:this code can be execute before build
    WidgetsBinding.instance.addPostFrameCallback((_) {
      //todo:this code can be execute after build
      mostRecentProvider.redMostRecentList();
    });
  }

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    mostRecentProvider = Provider.of<MostRecentProvider>(context);
    return mostRecentProvider.mostRecentList.isEmpty
        ? SizedBox()
        : Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Most Recently', style: AppStyles.bold16white),
            SizedBox(height: height * 0.02),
            SizedBox(
              height: height * 0.18,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemBuilder: (context, index) {
                  return Container(
                    padding: EdgeInsets.symmetric(horizontal: width * 0.04),
                    decoration: BoxDecoration(
                      color: AppColors.primaryColor,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      children: [
                        Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              QuranResources
                                  .englishQuranSuraList[mostRecentProvider
                                  .mostRecentList[index]],
                              style: AppStyles.bold24Black,
                            ),
                            Text(
                              QuranResources
                                  .arabicQuranSuraList[mostRecentProvider
                                  .mostRecentList[index]],
                              style: AppStyles.bold24Black,
                            ),
                            Text(
                              QuranResources.versesNumberList[mostRecentProvider
                                  .mostRecentList[index]],
                              style: AppStyles.bold14Black,
                            ),
                          ],
                        ),
                        Image.asset(AppAssets.MostRecent),
                      ],
                    ),
                  );
                },
                separatorBuilder:
                    (context, index) => SizedBox(width: width * 0.04),
                itemCount: mostRecentProvider.mostRecentList.length,
              ),
            ),
          ],
        );
  }
}
