import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import '../model/trophy_model.dart';

class TrophyService {
  static const String baseUrl = 'http://195.88.211.177:5020/api';

  // static Future<TrophyModel?> fetchTrophy() async {
  //   try {
  //     final prefs = await SharedPreferences.getInstance();

  //     final userId = prefs.getInt('user_id');
  //     print(userId);
  //     final response = await http.get(Uri.parse('$baseUrl/trophy/$userId'));

  //     if (response.statusCode == 200) {
  //       final data = jsonDecode(response.body);
  //       return TrophyModel.fromJson(data);
  //     } else {
  //       print('❌ Gagal load trophy: ${response.statusCode}');
  //       return null;
  //     }
  //   } catch (e) {
  //     print('❌ Error fetch trophy: $e');
  //     return null;
  //   }
  // }
  static Future<TrophyModel?> fetchTrophy(int userId) async {
    try {
      final response = await http.get(Uri.parse('$baseUrl/trophy/$userId'));
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return TrophyModel.fromJson(data);
      } else {
        print('❌ Gagal load trophy: ${response.statusCode}');
        return null;
      }
    } catch (e) {
      print('❌ Error fetch trophy: $e');
      return null;
    }
  }
}
