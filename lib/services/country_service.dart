import 'dart:convert';
import 'package:flutter/services.dart';
import '../models/country.dart';

class CountryService {
  static Future<List<Country>> loadCountries() async {
    final String jsonString = await rootBundle.loadString(
      'lib/assets/data/pays_info.json',
    );
    final List<dynamic> jsonData = jsonDecode(jsonString);
    return jsonData.map((json) => Country.fromJson(json)).toList();
  }
}
