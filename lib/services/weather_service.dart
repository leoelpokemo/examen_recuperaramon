import 'dart:convert';
import 'package:http/http.dart' as http;

Future<Map<String, dynamic>> getWeather() async {

  var url = Uri.parse(
    "https://api.openweathermap.org/data/2.5/weather?q=Monterrey&appid=558b8ea7339d6b3fcf551c92e1d97748&units=metric"
  );

  var response = await http.get(url);

  var data = jsonDecode(response.body);

  return {
    "temp": data["main"]["temp"],
    "city": data["name"],
    "icon": data["weather"][0]["icon"]
  };
}