import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:weather_app/ui/custom_widget.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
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
                          Text(
                            'Location',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text('Last Update :Date - Time'),
                        ],
                      ),
                      InkWell(
                        onTap: () {},
                        child: CircleAvatar(
                          radius: 25,
                          backgroundColor: const Color.fromARGB(
                            255,
                            255,
                            255,
                            255,
                          ),
                          child: Icon(
                            Icons.refresh_rounded,
                            color: const Color.fromARGB(255, 4, 4, 4),
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 20),
                  TextFormField(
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
                      'assets/lottie/cloudy.json',
                      width: 200,
                    ),
                  ),
                  Center(
                    child: RichText(
                      text: TextSpan(
                        style: TextStyle(
                          fontSize: 55,
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                        children: [
                          TextSpan(text: '72'),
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
                    child: Text(
                      'Clear Sky',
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
                        RichText(
                          text: TextSpan(
                            style: TextStyle(fontSize: 12, color: Colors.black),
                            children: [
                              TextSpan(text: '72'),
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
                            RichText(
                              text: TextSpan(
                                style: TextStyle(
                                  fontSize: 14,
                                  color: Colors.black,
                                ),
                                children: [
                                  TextSpan(text: '72'),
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
                            RichText(
                              text: TextSpan(
                                style: TextStyle(
                                  fontSize: 14,
                                  color: Colors.black,
                                ),
                                children: [
                                  TextSpan(text: '72'),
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
                          CustomContainerDetails(
                            icon: Icons.water_drop_outlined,
                            titletext: 'HUMIDITY',
                            datatext: '45 %',
                          ),
                          CustomContainerDetails(
                            icon: Icons.air_rounded,
                            titletext: 'WIND',
                            datatext: '12 m/s',
                          ),
                        ],
                      ),
                      SizedBox(height: 20),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          CustomContainerDetails(
                            icon: Icons.vertical_align_center_rounded,
                            titletext: 'PRESSURE',
                            datatext: '1020 hPa',
                          ),
                          CustomContainerDetails(
                            icon: Icons.remove_red_eye_outlined,
                            titletext: 'VISIBILITY',
                            datatext: '10 km',
                          ),
                        ],
                      ),
                      SizedBox(height: 20),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          CustomContainerDetails(
                            icon: Icons.cloud_queue,
                            titletext: 'CLOUDINESS',
                            datatext: '20 %',
                          ),
                          CustomContainerDetails(
                            icon: Icons.cloudy_snowing,
                            titletext: 'RAIN',
                            datatext: '0.5 mm',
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
                                     color: const Color.fromARGB(221, 8, 108, 249)
                                  ),
                                  SizedBox(width: 10),
                                  Column(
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
                                              text: '72',
                                              style: TextStyle(
                                                fontSize: 25,
                                                color: const Color.fromARGB(
                                                  221,
                                                  0,
                                                  0,
                                                  0,
                                                ),
                                                fontWeight: FontWeight.w500,
                                              ),
                                            ),
                                            WidgetSpan(
                                              child: Transform.translate(
                                                offset: Offset(0, -5),
                                                child: Text(
                                                  'o',
                                                  style: TextStyle(
                                                    fontSize: 20,
                                                    fontWeight: FontWeight.bold,
                                                  ),
                                                ),
                                              ),
                                            ),
                                            WidgetSpan(
                                              child: SizedBox(width: 3),
                                            ),
                                            TextSpan(
                                              text: '(NW)',
                                              style: TextStyle(
                                                fontSize: 25,
                                                color: const Color.fromARGB(
                                                  221,
                                                  0,
                                                  0,
                                                  0,
                                                ),
                                                fontWeight: FontWeight.w500,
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
                                    color: const Color.fromARGB(221, 8, 108, 249)
                                  ),
                                  SizedBox(width: 10),
                                  Column(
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
                                              text: '6.1',
                                              style: TextStyle(
                                                fontSize: 25,
                                                color: const Color.fromARGB(
                                                  221,
                                                  0,
                                                  0,
                                                  0,
                                                ),
                                                fontWeight: FontWeight.w500,
                                              ),
                                            ),
                                          
                                            WidgetSpan(
                                              child: SizedBox(width: 3),
                                            ),
                                            TextSpan(
                                              text: 'm/s',
                                              style: TextStyle(
                                                fontSize: 25,
                                                color: const Color.fromARGB(
                                                  221,
                                                  0,
                                                  0,
                                                  0,
                                                ),
                                                fontWeight: FontWeight.w500,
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
                              Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.center,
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
                                    '06:22 AM',
                                    style: TextStyle(
                                      fontSize: 25,
                                      color: const Color.fromARGB(221, 4, 4, 4),
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ],
                              ),
                              Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Icon(
                                    CupertinoIcons.sunset,
                                    color: const Color.fromARGB(255, 246, 111, 21),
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
                                    '06:22 AM',
                                    style: TextStyle(
                                      fontSize: 25,
                                      color: const Color.fromARGB(221, 4, 4, 4),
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
                          Text(
                            '37.7749° N, 122.4194° W',
                            style: TextStyle(
                              fontSize: 12,
                              color: const Color.fromARGB(221, 134, 133, 133),
                              fontWeight: FontWeight.w500,
                            ),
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
