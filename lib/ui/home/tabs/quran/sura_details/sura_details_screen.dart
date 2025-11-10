import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:islami_app/providers/most_recent_provider.dart';
import 'package:islami_app/ui/home/tabs/quran/quran_resources.dart';
import 'package:islami_app/ui/home/tabs/quran/sura_details/sura_content.dart';
import 'package:islami_app/utils/app_assets.dart';
import 'package:islami_app/utils/app_colors.dart';
import 'package:islami_app/utils/app_styles.dart';
import 'package:provider/provider.dart';

class SuraDetailsScreen extends StatefulWidget {
  SuraDetailsScreen({super.key});

  @override
  State<SuraDetailsScreen> createState() => _SuraDetailsScreenState();
}

class _SuraDetailsScreenState extends State<SuraDetailsScreen> {
  List<String> verses = [];
  late MostRecentProvider mostRecentProvider;

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    mostRecentProvider.redMostRecentList();
  }

  @override
  Widget build(BuildContext context) {
    var hight = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    mostRecentProvider = Provider.of<MostRecentProvider>(context);
    int index = ModalRoute.of(context)!.settings.arguments as int;
    if (verses.isEmpty) {
      loadSuraFile(index);
    }
    return Scaffold(
      appBar: AppBar(
        title: Text(
          QuranResources.englishQuranSuraList[index],
          style: AppStyles.bold20praimary,
        ),
      ),
      body: Container(
        decoration: const BoxDecoration(
          color: AppColors.blackBgColor,
          image: DecorationImage(
            image: AssetImage(AppAssets.detailsBG),
            fit: BoxFit.fill,
          ),
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: hight * 0.02),
          child: Column(
            children: [
              Text(
                QuranResources.arabicQuranSuraList[index],
                style: AppStyles.bold24praimary,
              ),
              Expanded(
                child:
                    verses.isEmpty
                        ? Center(
                          child: CircularProgressIndicator(
                            color: AppColors.primaryColor,
                          ),
                        )
                        : ListView.separated(
                          padding: EdgeInsets.only(top: hight * 0.04),
                          itemBuilder: (context, index) {
                            return SuraContent(
                              content: verses[index],
                              index: index,
                            );
                          },
                          separatorBuilder: (context, index) {
                            return SizedBox(height: hight * 0.02);
                          },
                          itemCount: verses.length,
                        ),
              ),
              SizedBox(height: hight * 0.15),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> loadSuraFile(int index) async {
    String fileContent = await rootBundle.loadString(
      'assets/files/surasFile/${index + 1}.txt',
    );
    List<String> suraLines = fileContent.split('\n');
    verses = suraLines;
    setState(() {});
  }
}
