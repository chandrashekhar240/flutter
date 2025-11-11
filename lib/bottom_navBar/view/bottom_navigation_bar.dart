import 'package:e_commerce_app/bottom_navBar/view_modal/bottom_nav_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CustomBottomNavigationBar extends StatefulWidget {
  const CustomBottomNavigationBar({super.key});

  @override
  State<CustomBottomNavigationBar> createState() =>
      _CustomBottomNavigationBarState();
}

class _CustomBottomNavigationBarState extends State<CustomBottomNavigationBar> {
  final BottomNavController controller = Get.put(BottomNavController());

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Scaffold(
        body: controller.pages[controller.pageIndex.value],
        bottomNavigationBar: Container(
          height: 60,
          decoration: BoxDecoration(
            color: Color(0XFF4C8055),
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(10),
              topRight: Radius.circular(10),
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            crossAxisAlignment: CrossAxisAlignment.center,
            children:
                controller.icons.map((icon) {
                  final int index = controller.icons.indexOf(icon);
                  final bool isActive = controller.pageIndex.value == index;

                  return IconButton(
                    onPressed: () {
                      controller.setPageIndex(icon['iconId']);
                    },
                    icon:
                        isActive
                            ? Icon(
                              icon['iconFilled'],
                              size: 36,
                              color: Colors.white,
                            )
                            : Icon(
                              icon['icon'],
                              size: 24,
                              color: Colors.white,
                            ),
                  );
                }).toList(),
          ),
        ),
      ),
    );
  }
}
