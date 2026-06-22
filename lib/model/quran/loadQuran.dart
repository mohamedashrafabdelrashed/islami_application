import 'dart:convert';

import 'package:flutter/services.dart';

class LoadQuran{
 static Future<Map<String,dynamic>> LoadData()async{
final data = await rootBundle.loadString("assets/quran.json");
    Map<String, dynamic> jsonData = jsonDecode(data);
    
    return jsonData;
  }
}