import 'package:flutter/material.dart';

class LogOrCreate extends StatelessWidget {
  const LogOrCreate({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Container(
        padding: EdgeInsets.all(0),
        decoration: BoxDecoration(
          image: DecorationImage(image: AssetImage("imgs/Um.png")),
        ),
      ),
    );
  }
}
