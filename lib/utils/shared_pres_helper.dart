import 'package:shared_preferences/shared_preferences.dart';

class SharesPrefsKeys {
  static const String mostRecentKey = 'most_recent';
}

//todo: save data => write data => save last sura index
void saveLastSuraIndex(int newSuraIndex) async {
  final SharedPreferences prefs = await SharedPreferences.getInstance();
  //todo: get list from shared prefs
  List<String> mostRecentList =
      prefs.getStringList(SharesPrefsKeys.mostRecentKey) ?? [];

  //todo: duplicate
  if (mostRecentList.contains('$newSuraIndex')) {
    mostRecentList.remove('$newSuraIndex');
    mostRecentList.insert(0, '$newSuraIndex');
  } else {
    //todo: add new sura index
    mostRecentList.insert(0, '$newSuraIndex');
  }
  if (mostRecentList.length > 5) {
    mostRecentList.removeLast();
  }

  //todo: save last sura index in shared prefs
  await prefs.setStringList(SharesPrefsKeys.mostRecentKey, mostRecentList);
}
