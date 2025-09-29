import 'package:flutter/material.dart';
import 'pages/home_page.dart';
import 'pages/COA.dart';
import 'pages/CBAE.dart';
import 'pages/COE.dart';
import 'pages/CCS.dart';

class MainNavigationPage extends StatefulWidget {
  @override
  _MainNavigationPageState createState() => _MainNavigationPageState();
}

class _MainNavigationPageState extends State<MainNavigationPage> {
  int _selectedIndex = 2; // Start with Homepage
  PageController _pageController = PageController(initialPage: 2);

  final List<Widget> _pages = [
    COA(),
    CBAE(),
    HomePage(),
    COE(),
    CCS(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          NavigationRail(
            selectedIndex: _selectedIndex,
            onDestinationSelected: (int index) {
              setState(() {
                _selectedIndex = index;
              });
              _pageController.animateToPage(
                index,
                duration: Duration(milliseconds: 300),
                curve: Curves.easeInOut,
              );
            },
            labelType: NavigationRailLabelType.all,
            selectedIconTheme: IconThemeData(color: Colors.red),
            unselectedIconTheme: IconThemeData(color: Colors.grey),
            destinations: [
              NavigationRailDestination(
                icon: Icon(Icons.school),
                label: Text('COA'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.school),
                label: Text('CBAE'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.home),
                label: Text('Home'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.school),
                label: Text('COE'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.school),
                label: Text('CCS'),
              ),
            ],
          ),
          Expanded(
            child: PageView(
              controller: _pageController,
              children: _pages,
              onPageChanged: (index) {
                setState(() {
                  _selectedIndex = index;
                });
              },
            ),
          ),
        ],
      ),
    );
  }
}
