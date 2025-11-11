import 'package:e_commerce_app/bottom_navBar/view/bottom_navigation_bar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:slide_to_act/slide_to_act.dart';

class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _floatController;
  late Animation<Offset> _floatAnimation;

  @override
  void initState() {
    super.initState();

    // Float animation controller
    _floatController = AnimationController(
      duration: const Duration(seconds: 1),
      vsync: this,
    )..repeat(reverse: true); // makes it go back and forth

    _floatAnimation = Tween<Offset>(
      begin: Offset.zero,
      end: Offset(0.05, -0.1), // small upward movement
    ).animate(
      CurvedAnimation(parent: _floatController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _floatController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          SizedBox.expand(
            child: Image.asset(
              'assets/images/welcome_img.jpeg',
              fit: BoxFit.cover,
            ),
          ),
          Positioned(
            top: MediaQuery.sizeOf(context).height * 0.05,
            left: MediaQuery.sizeOf(context).width * 0.05,

            child: Row(
              mainAxisSize: MainAxisSize.max,
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.center,
              spacing: MediaQuery.sizeOf(context).width * 0.02,
              children: <Widget>[
                SizedBox(
                  width: MediaQuery.sizeOf(context).width * 0.1,
                  child: Image.asset('assets/images/app_logo.png'),
                ),
                Text(
                  'Your Store',
                  style: TextStyle(
                    fontSize: MediaQuery.sizeOf(context).height * 0.025,
                    color: Color(0XFF4C8055),
                    fontWeight: FontWeight.w600,
                    fontFamily: 'Raleway',
                  ),
                ),
              ],
            ),
          ),
          Positioned(
            top: MediaQuery.sizeOf(context).height * 0.11,
            left: MediaQuery.sizeOf(context).width * 0.05,
            child: Text(
              'Everything You Need,\nAll in One App',
              style: TextStyle(
                fontSize: MediaQuery.sizeOf(context).height * 0.04,
                color: Color(0XFF4C8055),
                fontWeight: FontWeight.w700,
                fontFamily: 'Raleway',
              ),
            ),
          ),
          Positioned(
            top: MediaQuery.sizeOf(context).height * 0.26,
            left: MediaQuery.sizeOf(context).width * 0.2,
            child: SlideTransition(
              position: _floatAnimation,
              child: SizedBox(
                width: MediaQuery.sizeOf(context).width * 0.2,
                height: MediaQuery.sizeOf(context).width * 0.2,
                child: Image.asset('assets/images/price_tag_three.png'),
              ),
            ),
          ),
          Positioned(
            bottom: MediaQuery.sizeOf(context).height * 0.25,
            right: MediaQuery.sizeOf(context).width * 0.24,
            child: SlideTransition(
              position: _floatAnimation,
              child: SizedBox(
                width: MediaQuery.sizeOf(context).width * 0.17,
                height: MediaQuery.sizeOf(context).width * 0.17,
                child: Image.asset('assets/images/price_tag_one.png'),
              ),
            ),
          ),
          Positioned(
            top: MediaQuery.sizeOf(context).height * 0.24,
            right: MediaQuery.sizeOf(context).width * 0.2,
            child: SlideTransition(
              position: _floatAnimation,
              child: SizedBox(
                width: MediaQuery.sizeOf(context).width * 0.2,
                height: MediaQuery.sizeOf(context).width * 0.2,
                child: Image.asset('assets/images/price_tag_two.png'),
              ),
            ),
          ),
          Positioned(
            bottom: MediaQuery.sizeOf(context).height * 0.03,
            right: 0,
            left: 0,
            child: Center(
              child: Container(
                width: MediaQuery.sizeOf(context).width * 0.8,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(50),
                ),
                alignment: Alignment.center,
                child: SizedBox(
                  width: double.infinity,
                  //  Stack(
                  //   children: [
                  child: SlideAction(
                    elevation: 2,
                    sliderRotate: false,
                    innerColor: const Color(0xFF4C8055),
                    outerColor: Colors.grey[50],
                    text: ' Slide to Proceed',
                    textStyle: TextStyle(
                      color: Colors.grey[600],
                      fontSize: MediaQuery.sizeOf(context).height * 0.02,
                    ),
                    sliderButtonIcon: Icon(
                      Icons.double_arrow,
                      color: Colors.grey[300],
                    ),
                    onSubmit: () {
                      Get.to(CustomBottomNavigationBar());
                    },
                  ),
                  //   ],
                  // ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}


 // Positioned(
                      //   right: MediaQuery.sizeOf(context).width * 0.02,
                      //   top: MediaQuery.sizeOf(context).width * 0.02,
                      //   child: CircleAvatar(
                      //     radius: MediaQuery.sizeOf(context).width * 0.06,
                      //     backgroundColor: Colors.grey[300],
                      //     child: const Icon(
                      //       Icons.check,
                      //       color: Colors.white,
                      //       size: 18,
                      //     ),
                      //   ),
                      // ),