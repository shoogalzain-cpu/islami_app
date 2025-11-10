import 'package:flutter/material.dart';
import 'package:islami_app/onBoarding/on_boarding_screen.dart';
import 'package:islami_app/providers/most_recent_provider.dart';
import 'package:islami_app/ui/home/home_screen.dart';
import 'package:islami_app/ui/home/tabs/quran/sura_details/sura_details_screen.dart';
import 'package:islami_app/utils/app_routes.dart';
import 'package:islami_app/utils/app_them.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final SharedPreferences prefs = await SharedPreferences.getInstance();
  final bool showOnBoarding = prefs.getBool('onBoarding') ?? true;
  runApp(ChangeNotifierProvider(
      create: (context) => MostRecentProvider(),
      child: MyApp(showOnBoarding: showOnBoarding)));
}

class MyApp extends StatelessWidget {
  const MyApp({required this.showOnBoarding, super.key});

  final bool showOnBoarding;
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'islamic',
      debugShowCheckedModeBanner: false,
      initialRoute:
      showOnBoarding ? AppRoutes.onBoardingScreen
          : AppRoutes.homeRouteName,
      routes: {
        AppRoutes.onBoardingScreen: (context) => OnBoardingScreen(),
        AppRoutes.homeRouteName: (context) => HomeScreen(),
        AppRoutes.suraDetailsScreen: (context) => SuraDetailsScreen()
      },
      darkTheme: AppThem.darkThem,
      themeMode: ThemeMode.dark,
    );
  }
}
