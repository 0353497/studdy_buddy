import 'package:flutter/material.dart';
import 'package:studdy_buddy/pages/dashboard_page.dart';
import 'package:studdy_buddy/pages/planner_page.dart';
import 'package:studdy_buddy/pages/profile_page.dart';
import 'package:studdy_buddy/pages/search_page.dart';

class OwnNavBar extends StatefulWidget {
  const OwnNavBar({super.key});

  @override
  State<OwnNavBar> createState() => _OwnNavBarState();
}

class _OwnNavBarState extends State<OwnNavBar> {
  int _selectedIndex = 0;
  static const List<Widget> _widgetOptions = <Widget>[
    DashboardPage(),
    SearchPage(),
    PlannerPage(),
    ProfilePage(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(child: _widgetOptions.elementAt(_selectedIndex)),
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        backgroundColor: Color(0xff248be8),
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            backgroundColor: Colors.transparent,
            icon: Icon(Icons.dashboard),
            label: 'Dashboard',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.search),
            label: 'zoeken',
            backgroundColor: Colors.transparent,
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.event),
            label: 'planner',
            backgroundColor: Colors.transparent,
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.account_circle),
            label: 'profiel',
            backgroundColor: Colors.transparent,
          ),
        ],
        currentIndex: _selectedIndex,
        selectedItemColor: Colors.white,
        selectedLabelStyle: TextStyle(
          decoration: TextDecoration.underline,
          decorationColor: Colors.white,
        ),
        unselectedItemColor: Colors.white,
        unselectedLabelStyle: TextStyle(
          color: Colors.white,
          decoration: TextDecoration.none,
        ),
        onTap: _onItemTapped,
      ),
    );
  }
}
