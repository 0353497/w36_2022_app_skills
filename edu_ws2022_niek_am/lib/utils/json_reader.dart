import 'dart:convert';

import 'package:flutter/services.dart';

class JsonReader {
  static Future<List<Map<String, dynamic>>> readJson(String url) async {
    String jsonString = await rootBundle.loadString(url);
    List<dynamic> jsonData = jsonDecode(jsonString);
    List<Map<String, dynamic>> result = [];
    for (var item in jsonData) {
      if (item is Map<String, dynamic>) {
        result.add(item);
      }
    }
    
    return result;
  }
}