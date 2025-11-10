import 'dart:convert';

import 'package:intl/intl.dart';
import 'package:islami_app/model/RadioReceiterModel.dart';
import 'package:islami_app/model/RadioResponseModel.dart';
import 'package:http/http.dart' as http;
import 'package:islami_app/model/ReceitersResponseModel.dart';
import 'package:islami_app/model/prayer_response_model.dart';

class ApiManager {
  static Future<RadioResponseModel> getRadioData() async {
    try {
      Uri uri = Uri.parse('https://www.mp3quran.net/api/v3/radios?!anguage=ar');
      var response = await http.get(uri);
      var jsonResponse = jsonDecode(response.body);
      return RadioResponseModel.fromJson(jsonResponse);
    } catch (e) {
      rethrow;
    }
  }

  static Future<ReceitersResponseeModel> getReceitersData() async {
    try {
      Uri uri = Uri.parse('https://www.mp3quran.net/api/v3/reciters');
      var response = await http.get(uri);
      var jsonResponse = jsonDecode(response.body);
      return ReceitersResponseeModel.fromJson(jsonResponse);
    } catch (e) {
      rethrow;
    }
  }

  static Future<RadioReceiterModel> getAllData() async {
    try {
      final result = await Future.wait([getRadioData(), getReceitersData()]);
      return RadioReceiterModel(
        radioResponseModel: result[0] as RadioResponseModel,
        receitersResponseeModel: result[1] as ReceitersResponseeModel,
      );
    } catch (e) {
      rethrow;
    }
  }

  static Future<PrayerResponseModel> getPrayingData() async {
    try {
      String date = DateFormat('dd-MM-yyyy').format(DateTime.now());
      Uri uri = Uri.parse(
        'https://api.aladhan.com/v1/timingsByCity/$date?city=alexandria&country=egypt',
      );
      var response = await http.get(uri);
      var jsonResponse = jsonDecode(response.body);
      return PrayerResponseModel.fromJson(jsonResponse);
    } catch (e) {
      rethrow;
    }
  }
}
