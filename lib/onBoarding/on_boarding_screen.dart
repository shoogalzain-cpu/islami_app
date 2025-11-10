import 'package:flutter/material.dart';
import 'package:islami_app/onBoarding/on_boarding_model.dart';
import 'package:islami_app/onBoarding/widgets/dots_indicator.dart';
import 'package:islami_app/ui/home/home_screen.dart';
import 'package:islami_app/utils/app_colors.dart';
import 'package:islami_app/utils/app_routes.dart';
import 'package:shared_preferences/shared_preferences.dart';

class OnBoardingScreen extends StatefulWidget {
  const OnBoardingScreen({super.key});

  static String routeName = "onBoarding";

  @override
  State<OnBoardingScreen> createState() => _OnBoardingScreenState();
}

class _OnBoardingScreenState extends State<OnBoardingScreen> {
  List<OnBoardingModel> OnBoardingPages = [
    OnBoardingModel(
      imagePath: "assets/images/welcome.png",
      title: "Welcome To Islmi App",
    ),
    OnBoardingModel(
      imagePath: "assets/images/welcome2.png",
      title: "Welcome To Islami",
      description: "We Are Very Excited To Have You In Our Community",
    ),
    OnBoardingModel(
      imagePath: "assets/images/reading.png",
      title: "Reading the Quran",
      description: "Read, and your Lord is the Most Generous",
    ),
    OnBoardingModel(
      imagePath: "assets/images/bearish.png",
      title: "Bearish",
      description: "Praise the name of your Lord, the Most High",
    ),
    OnBoardingModel(
      imagePath: "assets/images/quran.png",
      title: "Holy Quran Radio",
      description:
          "You can listen to the Holy Quran Radio through the application for free and easily",
    ),
  ];
  PageController pageController = PageController();
  int currentIndex = 0;

  @override
  void initState() {
    pageController.addListener(() {
      int newIndex = pageController.page?.toInt() ?? 0;
      if (newIndex != currentIndex) {
        setState(() {
          currentIndex = newIndex;
        });
      }
    });
    // TODO: implement initState
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    Size screenSize = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: AppColors.blackBgColor,
      body: SafeArea(
        child: Column(
          children: [
            Image.asset(
              "assets/images/islami.png",
              height: screenSize.height * 0.2,
            ),
            Expanded(
              child: PageView.builder(
                controller: pageController,
                itemBuilder: (context, index) {
                  return Column(
                    children: [
                      Image.asset(
                        OnBoardingPages[index].imagePath,
                        height: screenSize.height * 0.45,
                      ),
                      Text(
                        OnBoardingPages[index].title,
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 30,
                          color: AppColors.primaryColor,
                        ),
                      ),
                      if (OnBoardingPages[index].description != null)
                        Padding(
                          padding: EdgeInsets.only(
                            top: screenSize.height * .06,
                          ),
                          child: Text(
                            OnBoardingPages[index].description!,
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                              color: AppColors.primaryColor,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ),
                    ],
                  );
                },
                itemCount: OnBoardingPages.length,
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                TextButton(
                  onPressed:
                      currentIndex != 0
                          ? () {
                            pageController.animateToPage(
                              currentIndex - 1,
                              duration: const Duration(milliseconds: 300),
                              curve: Curves.bounceInOut,
                            );
                          }
                          : null,
                  child: Text(
                    currentIndex != 0 ? "Back" : "",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: AppColors.primaryColor,
                    ),
                  ),
                ),
                const Spacer(),
                ...List.generate(OnBoardingPages.length, (index) {
                  return DotsIndicator(isActive: currentIndex == index);
                }),

                const Spacer(),

                TextButton(
                  onPressed: () async {
                    if (currentIndex != OnBoardingPages.length - 1) {
                      pageController.animateToPage(
                        currentIndex + 1,
                        duration: const Duration(milliseconds: 300),
                        curve: Curves.bounceInOut,
                      );
                    } else {
                      final SharedPreferences prefs =
                          await SharedPreferences.getInstance();
                      await prefs.setBool('onBoarding', false);
                      Navigator.of(
                        context,
                      ).pushReplacementNamed(AppRoutes.homeRouteName);
                    }
                  },
                  child: Text(
                    currentIndex != OnBoardingPages.length - 1
                        ? "Next"
                        : "Finish",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: AppColors.primaryColor,
                    ),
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
