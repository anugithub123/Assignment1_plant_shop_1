import 'package:flutter/material.dart';
import 'package:plant_shop1/models/screen_item.dart';
import 'package:plant_shop1/screens/account.dart';
import 'package:plant_shop1/screens/cart.dart';
import 'package:plant_shop1/screens/grid.dart';
import 'package:plant_shop1/screens/home.dart';
import 'package:plant_shop1/widget/bottom_menu_navigator.dart';

class MainScreensContainer extends StatefulWidget {
  const MainScreensContainer({super.key});

  @override
  MainScreensContainerState createState() => MainScreensContainerState();
}

class MainScreensContainerState extends State<MainScreensContainer> {
  int _selectedIndex = 0;

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  static final List<ScreenItem> _screens = <ScreenItem>[
    ScreenItem(navIcon: Icons.home_outlined, screenContent: Home()),
    ScreenItem(navIcon: Icons.grid_view, screenContent: Grid()),
    ScreenItem(navIcon: Icons.shopping_cart_outlined, screenContent: Cart()),
    ScreenItem(navIcon: Icons.person_outlined, screenContent: Account()),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        color: Colors.white,
        child: _screens[_selectedIndex].screenContent,
      ),
      bottomNavigationBar: BottomMenuNavigator(
        selectedIndex: _selectedIndex,
        onItemTapped: _onItemTapped,
        items: _screens,
      ),
    );
  }
}
