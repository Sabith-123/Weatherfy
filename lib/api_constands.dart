class ApiConstands {
  static final domain = 'https://api.openweathermap.org/data/2.5/weather';
  static final api = '9ad77082307cf78598e5cff5c3e3c6b8';
  static final apiLink =
      'https://api.openweathermap.org/data/2.5/weather?lat={lat}&lon={lon}&appid=$api';
  static String placeApi(String city) =>
      "https://api.openweathermap.org/geo/1.0/direct?q=$city&limit=1&appid=$api";
}
