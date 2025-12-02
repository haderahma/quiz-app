import 'package:flutter/material.dart';
import 'package:quiz_app/feature/models/model.dart';
import 'package:quiz_app/feature/views/home_screen_body.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return PageView.builder(itemCount: question.length,
      itemBuilder: (BuildContext context, int index) { 
      return HomeScreenBody(index: index,);
     },

    );
  }
}