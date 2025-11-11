import 'package:e_commerce_app/authentication/login/view/login.dart';
import 'package:e_commerce_app/graph_screen/graph_screen.dart';
import 'package:e_commerce_app/profile/view/profile_screen.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: <Widget>[
            Text(
              'Hey, Pankaj',
              style: TextStyle(
                fontSize: MediaQuery.sizeOf(context).height * 0.017,
                fontWeight: FontWeight.w600,
                color: Colors.grey[600],
              ),
            ),
            GestureDetector(
              // onTap: () => Get.to(ProfileScreen()),
              onTap: () => Get.to(GraphScreen()),
              child: Container(
                width: MediaQuery.sizeOf(context).width * 0.07,
                height: MediaQuery.sizeOf(context).width * 0.07,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Color(0XFF4C8055),
                ),
                child: Icon(Icons.person, size: MediaQuery.sizeOf(context).height*0.02, color: Colors.white,),
              ),
            ),
            // IconButton(
            //   onPressed: () async {
            //     await FirebaseAuth.instance.signOut();
            //     Get.off(LogIn());
            //   },
            //   icon: Icon(Icons.logout),
            // ),
          ],
        ),
      ),
      body: Stack(
        children: <Widget>[
          Positioned(
            top: MediaQuery.sizeOf(context).height * 0.01,
            left: MediaQuery.sizeOf(context).width * 0.05,
            child: Text(
              'What you are looking for...',
              style: TextStyle(
                fontSize: MediaQuery.sizeOf(context).height * 0.03,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          Positioned(
            top: MediaQuery.sizeOf(context).height * 0.1,
            left: MediaQuery.sizeOf(context).width * 0.07,
            child: cards(context, Icons.fastfood, "Groceries", () {}),
          ),
          Positioned(
            top: MediaQuery.sizeOf(context).height * 0.1,
            right: MediaQuery.sizeOf(context).width * 0.07,
            child: cards(
              context,
              Icons.electrical_services,
              "Electronics",
              () {},
            ),
          ),
          Positioned(
            top: MediaQuery.sizeOf(context).height * 0.37,
            left: MediaQuery.sizeOf(context).width * 0.07,
            child: cards(context, Icons.spa, "Beauty", () {}),
          ),
          Positioned(
            top: MediaQuery.sizeOf(context).height * 0.37,
            right: MediaQuery.sizeOf(context).width * 0.07,
            child: cards(context, Icons.devices_other, "Other Items", () {}),
          ),
        ],
      ),
    );
  }
}

Widget cards(
  BuildContext context,
  IconData icons,
  String text,
  Function onTap,
) {
  return InkWell(
    onTap: onTap as Function()?,
    child: Container(
      width: MediaQuery.sizeOf(context).width * 0.38,
      height: MediaQuery.sizeOf(context).height * 0.22,
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.2),
            blurRadius: 3.0,
            spreadRadius: 1,
            offset: const Offset(2, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisSize: MainAxisSize.max,
        mainAxisAlignment: MainAxisAlignment.center,
        spacing: MediaQuery.sizeOf(context).height * 0.02,
        children: <Widget>[
          Container(
            padding: EdgeInsets.all(5),
            width: MediaQuery.sizeOf(context).width * 0.15,
            height: MediaQuery.sizeOf(context).width * 0.15,
            decoration: BoxDecoration(
              color: Color(0XFF4C8055),
              shape: BoxShape.circle,
            ),
            child: Icon(
              icons,
              color: Colors.white,
              size: MediaQuery.sizeOf(context).height * 0.03,
            ),
          ),
          Text(
            text,
            style: TextStyle(
              fontSize: MediaQuery.sizeOf(context).height * 0.019,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    ),
  );
}
