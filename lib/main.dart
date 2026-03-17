import 'package:flutter/material.dart';
import 'package:weather_app/ui/home.dart';
import 'package:weather_app/ui/solash_screen.dart';

void main(){
  runApp(MyApp());
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: splash_scree(),

    );
  }
}