import 'package:flutter/material.dart';
import 'package:restapi_clean_architechture/screen/home_screen.dart';
import 'package:restapi_clean_architechture/screen/rest_api_handler.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Api Dio ',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: RestApiHandler(),
    );
  }
}
