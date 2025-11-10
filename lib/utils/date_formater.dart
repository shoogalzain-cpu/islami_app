import 'package:intl/intl.dart';
import 'package:islami_app/model/prayer_response_model.dart';

mixin Formatable {
  String? get day;

  String? get monthName;

  String? get year;
}

class DateFormatter {
  static formatDateGregorin(Gregorian date) {
    return '${date.day} ${date.month.en.substring(0, 3)},\n${date.year}';
  }

  static formatHijri(Hijri date) {
    return '${date.day} ${date.month.en.substring(0, 3)},\n${date.year}';
  }

  static Map<String, dynamic> sortPrayerTimes(
    Map<String, dynamic> prayerTimes,
  ) {
    var sortedEntries =
        prayerTimes.entries.toList()..sort((a, b) {
          var now = DateTime.now();

          DateTime aTime = DateFormat('HH:mm').parse(a.value);
          DateTime bTime = DateFormat('HH:mm').parse(b.value);

          DateTime dateTimeA = DateTime(
            now.year,
            now.month,
            now.day,
            aTime.hour,
            aTime.minute,
          );
          DateTime dateTimeB = DateTime(
            now.year,
            now.month,
            now.day,
            bTime.hour,
            bTime.minute,
          );

          if (dateTimeA.isBefore(now) || dateTimeA.isAtSameMomentAs(now)) {
            dateTimeA = dateTimeA.add(const Duration(days: 1));
          }

          if (dateTimeB.isBefore(now) || dateTimeB.isAtSameMomentAs(now)) {
            dateTimeB = dateTimeB.add(const Duration(days: 1));
          }

          return dateTimeA.compareTo(dateTimeB);
        });
    return Map<String, dynamic>.fromEntries(sortedEntries);
  }

  static Map<String, Duration> getNextPrayerCountDown(
    Map<String, dynamic> prayerTimes,
  ) {
    var now = DateTime.now();

    Map<String, Duration> timeDifferences = {};

    prayerTimes.forEach((prayName, timeString) {
      DateTime prayTime = DateFormat('HH:mm').parse(timeString);
      DateTime prayDateTime = DateTime(
        now.year,
        now.month,
        now.day,
        prayTime.hour,
        prayTime.minute,
      );

      if (prayDateTime.isBefore(now) || prayDateTime.isAtSameMomentAs(now)) {
        prayDateTime = prayDateTime.add(const Duration(days: 1));
      }

      Duration difference = prayDateTime.difference(now);
      timeDifferences[prayName] = difference;
    });
    return timeDifferences;
  }
}

class TimeConverter {
  static String to12hour(String time) {
    DateTime dateTime = DateFormat('HH:mm').parse(time);
    return DateFormat('hh:mm \na').format(dateTime);
  }
}
