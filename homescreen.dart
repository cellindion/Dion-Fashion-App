import 'package:flutter/material.dart';
import 'package:flutter_application_1/controllers/homescreencontroller.dart';
import 'package:flutter_application_1/views/screens/dashboard.dart';
import 'package:flutter_application_1/views/screens/orders.dart';
import 'package:flutter_application_1/views/screens/products.dart';
import 'package:flutter_application_1/views/screens/profile.dart';
import 'package:get/get.dart';

Homescreencontroller homescreencontroller = Homescreencontroller();
var myScreen = [Dashboard(), Products(), Orders(), Profile()];

class Homescreen extends StatelessWidget {
  const Homescreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: Obx(
        () => BottomNavigationBar(
          items: [
            BottomNavigationBarItem(
                icon: Icon(Icons.dashboard), label: "Dashboard"),
            BottomNavigationBarItem(icon: Icon(Icons.category), label: "Products"),
            BottomNavigationBarItem(
                icon: Icon(Icons.shopping_basket_rounded), label: "Bag"),
            BottomNavigationBarItem(icon: Icon(Icons.person), label: "Me"),
          ],
          currentIndex: homescreencontroller.selectedPageIndex.value,
          onTap: (index) => homescreencontroller.updateSelection(index),
          showUnselectedLabels: true,
          unselectedItemColor: Colors.blue,
          selectedItemColor: Colors.green,
        ),
      ),
      body: Obx(() => myScreen[homescreencontroller.selectedPageIndex.value]),
    );
  }
}
