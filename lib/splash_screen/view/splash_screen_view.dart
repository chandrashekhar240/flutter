import 'dart:async';

import 'package:e_commerce_app/splash_screen/view_modal/splash_screen_controller.dart';
import 'package:flutter/material.dart';
import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:get/get.dart';

class SplashScreenView extends StatefulWidget {
  const SplashScreenView({super.key});

  @override
  State<SplashScreenView> createState() => _SplashScreenViewState();
}

class _SplashScreenViewState extends State<SplashScreenView> {
  @override
  void initState() {
    super.initState();

    Timer(Duration(seconds: 2), controller.navigateTo);
  }

  final SplashScreenController controller = Get.put(SplashScreenController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        color: Color(0XFF4C8055),
        child: Center(
          // child: Expanded(
            child: Column(
              mainAxisSize: MainAxisSize.max,
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                Text(
                  "It's",
                  style: TextStyle(
                    color: Colors.grey[50],
                    fontSize: MediaQuery.sizeOf(context).height * 0.04,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: MediaQuery.sizeOf(context).height * 0.03),
                AnimatedTextKit(
                  animatedTexts: [
                    WavyAnimatedText(
                      'Your Store',
                      textStyle: TextStyle(
                        fontSize: MediaQuery.sizeOf(context).height * 0.045,
                        fontWeight: FontWeight.w600,
                        color: Colors.grey[50],
                      ),
                      speed: Duration(milliseconds: 150),
                    ),
                  ],
                  repeatForever: true,
                ),
              ],
            ),
          // ),
        ),
      ),
    );
  }
}
