import 'package:e_commerce_app/account/view/account_view.dart';
import 'package:e_commerce_app/home/view/home_view.dart';
import 'package:e_commerce_app/orders/view/orders_view.dart';
import 'package:e_commerce_app/shopping_cart/view/shopping_cart_view.dart';
import 'package:e_commerce_app/whishlist/view/whislist_view.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BottomNavController extends GetxController {
  RxInt pageIndex = 2.obs;
  RxBool isActive = false.obs;
  final RxList pages =
      [
        const AccountView(),
        const ShoppingCartView(),
        const HomeView(),
        const WhislistView(),
        const OrdersView(),
      ].obs;

  final RxList<Map<String, dynamic>> icons =
      [
        {
          'iconId': 1,
          'icon': Icons.person_outline,
          'iconFilled': Icons.person,
        },
        {
          'iconId': 2,
          'icon': Icons.shopping_cart_outlined,
          'iconFilled': Icons.shopping_cart,
        },
        {
          'iconId': 3,
          'icon': Icons.home_outlined,
          'iconFilled': Icons.home,
        },
        {
          'iconId': 4,
          'icon': Icons.favorite_outline,
          'iconFilled': Icons.favorite,
        },
        {
          'iconId': 5,
          'icon': Icons.shopping_bag_outlined,
          'iconFilled': Icons.shopping_bag,
        },
      ].obs;

      void setPageIndex(int iconId){
        int index = icons.indexWhere((icon) => icon['iconId'] == iconId);
        if(index != -1){
          pageIndex.value = index;
        }
      }
}
