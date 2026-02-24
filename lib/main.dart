import 'package:flutter/material.dart';
import 'package:tasbih_counter_app/Screen/tasbih_counter_page.dart';
import 'package:tasbih_counter_app/widget/bottom_navigation_bar.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
      home: BottomNavExample(),
    );
  }
}
