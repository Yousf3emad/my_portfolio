import 'package:flutter/material.dart';
import 'package:my_portfolio/pages/portfolio.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      
      title: 'Youssef Emad',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(),
      home: Portfolio(),
      
    );
  }
}