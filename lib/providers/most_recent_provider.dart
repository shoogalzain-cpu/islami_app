import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../utils/shared_pres_helper.dart';

class MostRecentProvider extends ChangeNotifier {
  // todo: data - function
  List<int> mostRecentList = [];

  //todo: read data => get most recent list from shared pref
  void redMostRecentList() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    List<String> mostRecentListAsString =
        prefs.getStringList(SharesPrefsKeys.mostRecentKey) ?? [];
    //todo: List<String> >= List<int>
    mostRecentList =
        mostRecentListAsString.map((element) => int.parse(element)).toList();
    notifyListeners();
  }
}
