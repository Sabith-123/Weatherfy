import 'package:flutter/material.dart';
import 'package:weather_app/ui/home.dart';

class splash_scree extends StatefulWidget {
  const splash_scree({super.key});

  @override
  State<splash_scree> createState() => _splash_screeState();
}

class _splash_screeState extends State<splash_scree> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    Future.delayed(
      Duration(milliseconds: 1000),
      () => Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (context) => Home()),
        (route) => false,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Image(image: AssetImage('assets/images/splash_screenlogo.png')),
          ],
        ),
      ),
    );
  }
}
