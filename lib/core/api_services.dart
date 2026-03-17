import 'dart:convert';
import 'dart:developer';

import 'package:weather_app/api_constands.dart';
import 'package:http/http.dart' as http ;
import 'package:weather_app/models/openweather_model.dart';


class ApiServices {

final baseUrl = ApiConstands.domain;

final apiKey = ApiConstands.api;
//==== api service for based on latitude and longitute
Future<Openweathermodel?> getWeather(double lat, double long) async {
  try {
    final response = await http
        .get(Uri.parse('$baseUrl?lat=$lat&lon=$long&appid=$apiKey'))
        .timeout(const Duration(seconds: 3));

    if (response.statusCode == 200) {
      final body = jsonDecode(response.body);
      return Openweathermodel.fromJson(body);
    }

    return null;
  } catch (e) {
    log("Weather API error: $e");
    return null;
  }
}

//==== api service for based on place 

Future<Map<String, dynamic>?> getPlace(String city) async {
  final response = await http.get(Uri.parse(ApiConstands.placeApi(city)));

  if (response.statusCode == 200) {
    final data = jsonDecode(response.body);

    if (data.isNotEmpty) {
      return data[0]; // first result
    }
  }

  return null;
}

}

