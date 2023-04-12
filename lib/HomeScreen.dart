import 'package:flutter/material.dart';
import 'package:service_provider/SubScreen/DonateScreen.dart';
import 'package:service_provider/SubScreen/GoOutScreen.dart';
import 'package:service_provider/SubScreen/NutritionScreen.dart';
import 'package:service_provider/SubScreen/OrderScreen.dart';
import 'package:service_provider/SubScreen/ProScreen.dart';

class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List screens = [
    OrderScreen(),
    GoOutScreen(),
    ProScreen(),
    NutritionScreen(),
    DonateScreen()
  ];

  int currenIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: screens[currenIndex],
      bottomNavigationBar: BottomNavigationBar(
        selectedItemColor: Colors.black,
        unselectedItemColor: Color(0xFF1971C2),
        showSelectedLabels: true,
        showUnselectedLabels: true,
        currentIndex: currenIndex,
        onTap: (val) {
          setState(() {
            currenIndex = val;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(
              Icons.widgets_outlined,
              color: Color(0xFF1971C2),
            ),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: Icon(
              Icons.wysiwyg_sharp,
              color: Color(0xFF1971C2),
            ),
            label: "Bookings",
          ),
          BottomNavigationBarItem(
            icon: Icon(
              Icons.monetization_on,
              color: Color(0xFF1971C2),
            ),
            label: "SC Royal",
          ),
          BottomNavigationBarItem(
            icon: Icon(
              Icons.wallet,
              color: Color(0xFF1971C2),
            ),
            label: "Wallet",
          ),
          BottomNavigationBarItem(
            icon: Icon(
              Icons.settings,
              color: Color(0xFF1971C2),
            ),
            label: "Settings",
          ),
        ],
      ),
    );
  }
}
