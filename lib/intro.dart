// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:umshare/page2.dart';

class Intro extends StatefulWidget {
  const Intro({super.key});

  @override
  State<Intro> createState() => _IntroState();
}

class _IntroState extends State<Intro> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 5), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const Page2()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset("imgs/Logo.png"),
            SizedBox(height: 8.0),
            Text(
              "UMShare",
              style: TextStyle(
                fontFamily: 'Kavoon',
                fontSize: 29,
                overflow: TextOverflow.ellipsis,
                decoration: TextDecoration.none,
                color: Colors.black,
              ),
            ),
            SpinKitThreeInOut(
              color: Color.fromARGB(255, 255, 218, 30), // Loader color
              size: 25.0, // Loader size
            ),
          ],
        ),
      ),
    );
  }
}
