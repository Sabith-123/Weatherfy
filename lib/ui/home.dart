import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:geolocator/geolocator.dart';
import 'package:intl/intl.dart';
import 'package:lottie/lottie.dart';
import 'package:shimmer/shimmer.dart';
import 'package:weather_app/core/api_services.dart';
import 'package:weather_app/models/openweather_model.dart';
import 'package:weather_app/ui/custom_widget.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  bool isrefersh = false;
  final searchctrl = TextEditingController();
  Openweathermodel? listData;
  double? lat;
  double? lon;
  final Kelvin = 273.15;
  String dateandtime = "";
  //===== get current location =====
  Future<void> getCurrentlocation() async {
    setState(() {
      isrefersh = true;
    });
    try {
      bool serviceEnabled;
      LocationPermission permission;
      serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (serviceEnabled == false) return;
      permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }
      final position = await Geolocator.getCurrentPosition();
      setState(() {
        lat = position.latitude;
        lon = position.longitude;
        dateandtime = DateFormat(
          'dd MMM yyyy - hh:mm a',
        ).format(DateTime.now());
      });
      getWeather();
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Error :${e}')));
    } finally {
      setState(() {
        isrefersh = false;
      });
    }
  }

  String getWindDirection(int deg) {
    if (deg >= 337.5 || deg < 22.5) return "N";
    if (deg < 67.5) return "NE";
    if (deg < 112.5) return "E";
    if (deg < 157.5) return "SE";
    if (deg < 202.5) return "S";
    if (deg < 247.5) return "SW";
    if (deg < 292.5) return "W";
    if (deg < 337.5) return "NW";
    return "N";
  }

  void getWeather() async {
    if (lat == null || lon == null) return;

    final data = await ApiServices().getWeather(lat!, lon!);

    if (!mounted) return;

    setState(() {
      listData = data;
    });
  }

  //===== Search place =====
  Future<void> searchPlace(String place) async {
    try {
      setState(() {
        isrefersh = true;
      });

      final result = await ApiServices().getPlace(place);

      if (result != null) {
        lat = result["lat"];
        lon = result["lon"];

        getWeather();
        setState(() {});
      }
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("City not found")));
    } finally {
      setState(() {
        isrefersh = false;
      });
    }
  }

  String getWeatherAnimation(String iconCode) {
    switch (iconCode) {
      case '01d':
        return 'assets/lottie/sunny.json';

      case '01n':
        return 'assets/lottie/cloudy.json';

      case '02d':
      case '02n':
      case '03d':
      case '03n':
      case '04d':
      case '04n':
        return 'assets/lottie/night-cloud.json';

      case '09d':
      case '09n':
      case '10d':
      case '10n':
        return 'assets/lottie/rainy.json';

      case '11d':
      case '11n':
        return 'assets/lottie/thunder.json';

      case '13d':
      case '13n':
        return 'assets/lottie/snow.json';

      case '50d':
      case '50n':
        return 'assets/lottie/fog.json';

      default:
        return 'assets/lottie/cloudy.json';
    }
  }

  @override
  void dispose() {
    searchctrl.dispose();
    super.dispose();
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    getCurrentlocation();
    // getWeather();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        color: const Color.fromARGB(255, 233, 245, 250),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          listData == null
                              ? Shimmer(
                                  gradient: LinearGradient(
                                    colors: [Colors.white, Colors.grey[300]!],
                                  ),
                                  child: Container(
                                    height: 20,
                                    width: 100,
                                    decoration: BoxDecoration(
                                      color: Colors.grey[200],
                                      borderRadius: BorderRadius.circular(5),
                                    ),
                                  ),
                                )
                              : Text(
                                  '${listData!.sys!.country},${listData!.name}',
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                          Text('${dateandtime}'),
                        ],
                      ),
                      InkWell(
                        onTap: () async {
                          await getCurrentlocation();
                        },
                        child: isrefersh
                            ? CircularProgressIndicator()
                            : CircleAvatar(
                                radius: 25,

                                backgroundColor: const Color.fromARGB(
                                  255,
                                  255,
                                  255,
                                  255,
                                ),
                                child: Icon(
                                  Icons.location_on_outlined,
                                  color: const Color.fromARGB(255, 4, 4, 4),
                                ),
                              ),
                      ),
                    ],
                  ),
                  SizedBox(height: 20),
                  TextFormField(
                    controller: searchctrl,
                    onFieldSubmitted: (value) {
                      if (value.isNotEmpty) {
                        searchPlace(value);
                      }
                    },
                    decoration: InputDecoration(
                      hintText: 'Search for a city',
                      filled: true,
                      fillColor: Colors.white,
                      prefixIcon: Icon(Icons.search),
                      border: OutlineInputBorder(
                        borderSide: BorderSide.none,
                        borderRadius: BorderRadius.circular(30),
                      ),
                      disabledBorder: OutlineInputBorder(
                        borderSide: BorderSide.none,
                        borderRadius: BorderRadius.circular(30),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide.none,
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                  ),

                  Center(
                    child: Lottie.asset(
                      listData != null && listData!.weather.isNotEmpty
                          ? getWeatherAnimation(listData!.weather[0].icon!)
                          : 'assets/lottie/cloudy.json',
                      width: 200,
                    ),
                  ),
                  listData == null
                      ? Center(
                          child: Shimmer(
                            gradient: LinearGradient(
                              colors: [Colors.white, Colors.grey[300]!],
                            ),
                            child: Container(
                              height: 50,
                              width: 150,
                              decoration: BoxDecoration(
                                color: Colors.grey[200],
                                borderRadius: BorderRadius.circular(5),
                              ),
                            ),
                          ),
                        )
                      : Center(
                          child: RichText(
                            text: TextSpan(
                              style: TextStyle(
                                fontSize: 55,
                                color: Colors.black,
                                fontWeight: FontWeight.bold,
                              ),
                              children: [
                                TextSpan(
                                  text: (listData!.main!.temp! - Kelvin)
                                      .toStringAsFixed(1),
                                ),
                                WidgetSpan(
                                  child: Transform.translate(
                                    offset: Offset(5, -18),
                                    child: Text(
                                      'o',
                                      style: TextStyle(
                                        fontSize: 45,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                ),
                                WidgetSpan(child: SizedBox(width: 5)),
                                TextSpan(text: 'C'),
                              ],
                            ),
                          ),
                        ),
                  Center(
                    child: listData == null
                        ? Shimmer(
                            gradient: LinearGradient(
                              colors: [Colors.white, Colors.grey[300]!],
                            ),
                            child: Container(
                              height: 20,
                              width: 100,
                              decoration: BoxDecoration(
                                color: Colors.grey[200],
                                borderRadius: BorderRadius.circular(5),
                              ),
                            ),
                          )
                        : Text(
                            '${listData!.weather[0].description}',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                  ),
                  SizedBox(height: 5),
                  Center(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text('Feels like', style: TextStyle(fontSize: 12)),
                        SizedBox(width: 4),
                        listData == null
                            ? Shimmer(
                                gradient: LinearGradient(
                                  colors: [Colors.white, Colors.grey[300]!],
                                ),
                                child: Container(
                                  height: 20,
                                  width: 100,
                                  decoration: BoxDecoration(
                                    color: Colors.grey[200],
                                    borderRadius: BorderRadius.circular(5),
                                  ),
                                ),
                              )
                            : RichText(
                                text: TextSpan(
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: Colors.black,
                                  ),
                                  children: [
                                    TextSpan(
                                      text:
                                          (listData!.main!.feelsLike! - Kelvin)
                                              .toStringAsFixed(1),
                                    ),
                                    WidgetSpan(
                                      child: Transform.translate(
                                        offset: Offset(0, -5),
                                        child: Text(
                                          'o',
                                          style: TextStyle(
                                            fontSize: 10,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ),
                                    ),
                                    WidgetSpan(child: SizedBox(width: 3)),
                                    TextSpan(text: 'C'),
                                  ],
                                ),
                              ),
                      ],
                    ),
                  ),

                  SizedBox(height: 10),
                  Center(
                    child: Container(
                      decoration: BoxDecoration(
                        color: const Color.fromARGB(255, 186, 237, 240),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(10),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text('H :'),
                            listData == null
                                ? Shimmer(
                                    gradient: LinearGradient(
                                      colors: [Colors.white, Colors.grey[300]!],
                                    ),
                                    child: Container(
                                      height: 20,
                                      width: 100,
                                      decoration: BoxDecoration(
                                        color: Colors.grey[200],
                                        borderRadius: BorderRadius.circular(5),
                                      ),
                                    ),
                                  )
                                : RichText(
                                    text: TextSpan(
                                      style: TextStyle(
                                        fontSize: 14,
                                        color: Colors.black,
                                      ),
                                      children: [
                                        TextSpan(
                                          text:
                                              (listData!.main!.tempMax! -
                                                      Kelvin)
                                                  .toStringAsFixed(1),
                                        ),
                                        WidgetSpan(
                                          child: Transform.translate(
                                            offset: Offset(0, -5),
                                            child: Text(
                                              'o',
                                              style: TextStyle(
                                                fontSize: 10,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                          ),
                                        ),
                                        WidgetSpan(child: SizedBox(width: 3)),
                                        TextSpan(text: 'C'),
                                      ],
                                    ),
                                  ),
                            SizedBox(width: 20),
                            Text('L :'),
                            listData == null
                                ? Shimmer(
                                    gradient: LinearGradient(
                                      colors: [Colors.white, Colors.grey[300]!],
                                    ),
                                    child: Container(
                                      height: 20,
                                      width: 100,
                                      decoration: BoxDecoration(
                                        color: Colors.grey[200],
                                        borderRadius: BorderRadius.circular(5),
                                      ),
                                    ),
                                  )
                                : RichText(
                                    text: TextSpan(
                                      style: TextStyle(
                                        fontSize: 14,
                                        color: Colors.black,
                                      ),
                                      children: [
                                        TextSpan(
                                          text:
                                              (listData!.main!.tempMin! -
                                                      Kelvin)
                                                  .toStringAsFixed(1),
                                        ),
                                        WidgetSpan(
                                          child: Transform.translate(
                                            offset: Offset(0, -5),
                                            child: Text(
                                              'o',
                                              style: TextStyle(
                                                fontSize: 10,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                          ),
                                        ),
                                        WidgetSpan(child: SizedBox(width: 3)),
                                        TextSpan(text: 'C'),
                                      ],
                                    ),
                                  ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 20),
                  Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          listData == null
                              ? Shimmer(
                                  gradient: LinearGradient(
                                    colors: [Colors.white, Colors.grey[300]!],
                                  ),
                                  child: Container(
                                    height: 20,
                                    width: 100,
                                    decoration: BoxDecoration(
                                      color: Colors.grey[200],
                                      borderRadius: BorderRadius.circular(5),
                                    ),
                                  ),
                                )
                              : CustomContainerDetails(
                                  icon: Icons.water_drop_outlined,
                                  titletext: 'HUMIDITY',
                                  datatext: '${listData!.main!.humidity} %',
                                ),
                          listData == null
                              ? Shimmer(
                                  gradient: LinearGradient(
                                    colors: [Colors.white, Colors.grey[300]!],
                                  ),
                                  child: Container(
                                    height: 20,
                                    width: 100,
                                    decoration: BoxDecoration(
                                      color: Colors.grey[200],
                                      borderRadius: BorderRadius.circular(5),
                                    ),
                                  ),
                                )
                              : CustomContainerDetails(
                                  icon: Icons.air_rounded,
                                  titletext: 'WIND',
                                  datatext: '${listData!.wind!.speed} m/s',
                                ),
                        ],
                      ),
                      SizedBox(height: 20),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          listData == null
                              ? Shimmer(
                                  gradient: LinearGradient(
                                    colors: [Colors.white, Colors.grey[300]!],
                                  ),
                                  child: Container(
                                    height: 20,
                                    width: 100,
                                    decoration: BoxDecoration(
                                      color: Colors.grey[200],
                                      borderRadius: BorderRadius.circular(5),
                                    ),
                                  ),
                                )
                              : CustomContainerDetails(
                                  icon: Icons.vertical_align_center_rounded,
                                  titletext: 'PRESSURE',
                                  datatext: '${listData!.main!.pressure} hPa',
                                ),
                          listData == null
                              ? Shimmer(
                                  gradient: LinearGradient(
                                    colors: [Colors.white, Colors.grey[300]!],
                                  ),
                                  child: Container(
                                    height: 20,
                                    width: 100,
                                    decoration: BoxDecoration(
                                      color: Colors.grey[200],
                                      borderRadius: BorderRadius.circular(5),
                                    ),
                                  ),
                                )
                              : CustomContainerDetails(
                                  icon: Icons.remove_red_eye_outlined,
                                  titletext: 'VISIBILITY',
                                  datatext:
                                      '${(listData!.visibility! / 1000).toStringAsFixed(1)} km',
                                ),
                        ],
                      ),
                      SizedBox(height: 20),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          listData == null
                              ? Shimmer(
                                  gradient: LinearGradient(
                                    colors: [Colors.white, Colors.grey[300]!],
                                  ),
                                  child: Container(
                                    height: 20,
                                    width: 100,
                                    decoration: BoxDecoration(
                                      color: Colors.grey[200],
                                      borderRadius: BorderRadius.circular(5),
                                    ),
                                  ),
                                )
                              : CustomContainerDetails(
                                  icon: Icons.cloud_queue,
                                  titletext: 'CLOUDINESS',
                                  datatext: '${listData!.clouds!.all}%',
                                ),
                          listData == null
                              ? Shimmer(
                                  gradient: LinearGradient(
                                    colors: [Colors.white, Colors.grey[300]!],
                                  ),
                                  child: Container(
                                    height: 20,
                                    width: 100,
                                    decoration: BoxDecoration(
                                      color: Colors.grey[200],
                                      borderRadius: BorderRadius.circular(5),
                                    ),
                                  ),
                                )
                              : CustomContainerDetails(
                                  icon: Icons.cloudy_snowing,
                                  titletext: 'RAIN',
                                  datatext:
                                      '${listData?.rain?.the1H ?? '0'} mm',
                                ),
                        ],
                      ),
                      SizedBox(height: 20),
                      Container(
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(15),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                children: [
                                  Icon(
                                    CupertinoIcons.compass_fill,
                                    size: 30,
                                    color: const Color.fromARGB(
                                      221,
                                      8,
                                      108,
                                      249,
                                    ),
                                  ),
                                  SizedBox(width: 10),
                                  listData == null
                                      ? Shimmer(
                                          gradient: LinearGradient(
                                            colors: [
                                              Colors.white,
                                              Colors.grey[300]!,
                                            ],
                                          ),
                                          child: Container(
                                            height: 20,
                                            width: 100,
                                            decoration: BoxDecoration(
                                              color: Colors.grey[200],
                                              borderRadius:
                                                  BorderRadius.circular(5),
                                            ),
                                          ),
                                        )
                                      : Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              'WIND DIRECTION',
                                              style: TextStyle(
                                                color: const Color.fromARGB(
                                                  221,
                                                  90,
                                                  90,
                                                  90,
                                                ),
                                                fontWeight: FontWeight.w500,
                                              ),
                                            ),
                                            RichText(
                                              text: TextSpan(
                                                style: TextStyle(
                                                  fontSize: 14,
                                                  color: Colors.black,
                                                ),
                                                children: [
                                                  TextSpan(
                                                    text:
                                                        '${listData!.wind!.deg ?? '0'}',
                                                    style: TextStyle(
                                                      fontSize: 25,
                                                      color:
                                                          const Color.fromARGB(
                                                            221,
                                                            0,
                                                            0,
                                                            0,
                                                          ),
                                                      fontWeight:
                                                          FontWeight.w500,
                                                    ),
                                                  ),
                                                  WidgetSpan(
                                                    child: Transform.translate(
                                                      offset: Offset(0, -5),
                                                      child: Text(
                                                        'o',
                                                        style: TextStyle(
                                                          fontSize: 20,
                                                          fontWeight:
                                                              FontWeight.bold,
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                  WidgetSpan(
                                                    child: SizedBox(width: 3),
                                                  ),
                                                  TextSpan(
                                                    text:
                                                        '(${getWindDirection(listData?.wind?.deg ?? 0)})',
                                                    style: TextStyle(
                                                      fontSize: 25,
                                                      color:
                                                          const Color.fromARGB(
                                                            221,
                                                            0,
                                                            0,
                                                            0,
                                                          ),
                                                      fontWeight:
                                                          FontWeight.w500,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ],
                                        ),
                                ],
                              ),
                              Row(
                                children: [
                                  Icon(
                                    CupertinoIcons.wind,
                                    size: 30,
                                    color: const Color.fromARGB(
                                      221,
                                      8,
                                      108,
                                      249,
                                    ),
                                  ),
                                  SizedBox(width: 10),
                                  listData == null
                                      ? Shimmer(
                                          gradient: LinearGradient(
                                            colors: [
                                              Colors.white,
                                              Colors.grey[300]!,
                                            ],
                                          ),
                                          child: Container(
                                            height: 20,
                                            width: 100,
                                            decoration: BoxDecoration(
                                              color: Colors.grey[200],
                                              borderRadius:
                                                  BorderRadius.circular(5),
                                            ),
                                          ),
                                        )
                                      : Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              'WIND GUST',
                                              style: TextStyle(
                                                color: const Color.fromARGB(
                                                  221,
                                                  90,
                                                  90,
                                                  90,
                                                ),
                                                fontWeight: FontWeight.w500,
                                              ),
                                            ),
                                            RichText(
                                              text: TextSpan(
                                                style: TextStyle(
                                                  fontSize: 14,
                                                  color: Colors.black,
                                                ),
                                                children: [
                                                  TextSpan(
                                                    text:
                                                        '${listData!.wind!.gust}',
                                                    style: TextStyle(
                                                      fontSize: 25,
                                                      color:
                                                          const Color.fromARGB(
                                                            221,
                                                            0,
                                                            0,
                                                            0,
                                                          ),
                                                      fontWeight:
                                                          FontWeight.w500,
                                                    ),
                                                  ),

                                                  WidgetSpan(
                                                    child: SizedBox(width: 3),
                                                  ),
                                                  TextSpan(
                                                    text: 'm/s',
                                                    style: TextStyle(
                                                      fontSize: 25,
                                                      color:
                                                          const Color.fromARGB(
                                                            221,
                                                            0,
                                                            0,
                                                            0,
                                                          ),
                                                      fontWeight:
                                                          FontWeight.w500,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ],
                                        ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                      SizedBox(height: 20),
                      Container(
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(15),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              listData == null
                                  ? Shimmer(
                                      gradient: LinearGradient(
                                        colors: [
                                          Colors.white,
                                          Colors.grey[300]!,
                                        ],
                                      ),
                                      child: Container(
                                        height: 20,
                                        width: 100,
                                        decoration: BoxDecoration(
                                          color: Colors.grey[200],
                                          borderRadius: BorderRadius.circular(
                                            5,
                                          ),
                                        ),
                                      ),
                                    )
                                  : Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      children: [
                                        Icon(
                                          Icons.wb_sunny_outlined,
                                          color: const Color.fromARGB(
                                            255,
                                            249,
                                            140,
                                            50,
                                          ),
                                          size: 28,
                                        ),

                                        Text(
                                          'SUNRISE',
                                          style: TextStyle(
                                            fontWeight: FontWeight.bold,
                                            color: const Color.fromARGB(
                                              221,
                                              90,
                                              90,
                                              90,
                                            ),
                                          ),
                                        ),
                                        Text(
                                          DateFormat('hh:mm a').format(
                                            DateTime.fromMillisecondsSinceEpoch(
                                              listData!.sys!.sunrise! * 1000,
                                            ),
                                          ),
                                          style: TextStyle(
                                            fontSize: 25,
                                            color: const Color.fromARGB(
                                              221,
                                              4,
                                              4,
                                              4,
                                            ),
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ),
                                      ],
                                    ),
                              listData == null
                                  ? Shimmer(
                                      gradient: LinearGradient(
                                        colors: [
                                          Colors.white,
                                          Colors.grey[300]!,
                                        ],
                                      ),
                                      child: Container(
                                        height: 20,
                                        width: 100,
                                        decoration: BoxDecoration(
                                          color: Colors.grey[200],
                                          borderRadius: BorderRadius.circular(
                                            5,
                                          ),
                                        ),
                                      ),
                                    )
                                  : Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      children: [
                                        Icon(
                                          CupertinoIcons.sunset,
                                          color: const Color.fromARGB(
                                            255,
                                            246,
                                            111,
                                            21,
                                          ),
                                          size: 28,
                                        ),

                                        Text(
                                          'SUNSET',

                                          style: TextStyle(
                                            fontWeight: FontWeight.bold,
                                            color: const Color.fromARGB(
                                              221,
                                              90,
                                              90,
                                              90,
                                            ),
                                          ),
                                        ),
                                        Text(
                                          DateFormat('hh:mm a').format(
                                            DateTime.fromMillisecondsSinceEpoch(
                                              listData!.sys!.sunset! * 1000,
                                            ),
                                          ),
                                          style: TextStyle(
                                            fontSize: 25,
                                            color: const Color.fromARGB(
                                              221,
                                              4,
                                              4,
                                              4,
                                            ),
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ),
                                      ],
                                    ),
                            ],
                          ),
                        ),
                      ),
                      SizedBox(height: 20),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.location_searching_rounded,
                            size: 20,
                            color: const Color.fromARGB(221, 134, 133, 133),
                          ),
                          SizedBox(width: 10),
                          Text(
                            'COORDNATES : ',
                            style: TextStyle(
                              fontSize: 12,
                              color: const Color.fromARGB(221, 134, 133, 133),
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          SelectableText(
                            '${lat}, ${lon}',
                            style: TextStyle(
                              fontSize: 12,
                              color: const Color.fromARGB(221, 134, 133, 133),
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          InkWell(
                            onTap: () {
                              Clipboard.setData(
                                ClipboardData(text: '${lat}, ${lon}'),
                              );
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text("Coordinates copied"),
                                  duration: Duration(seconds: 1),
                                ),
                              );
                            },
                            child: Icon(Icons.copy, size: 15),
                          ),
                        ],
                      ),
                      SizedBox(height: 20),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
