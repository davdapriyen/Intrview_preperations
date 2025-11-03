import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'Api_preprations/get/apiscreenget.dart';
import 'Api_preprations/post/api_screen.dart';

void main() {

  // Entry point of the app
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(

      // Sets the home screen of the app
      home: Apiscreen(),

      // Removes debug banner
      debugShowCheckedModeBanner: false,

      // Sets the app theme color
      theme: ThemeData(primarySwatch: Colors.indigo),
    );
  }
}
