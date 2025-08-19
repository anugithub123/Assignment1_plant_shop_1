import 'package:flutter/material.dart';
import 'package:plant_shop1/widget/main_screens_container.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Plant shop',
      debugShowCheckedModeBanner: false,
      home: MainScreensContainer(),
    );
  }
}
