import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:room_scout/pages/AboutusPage.dart';
import 'package:room_scout/pages/FilterPage.dart';
import 'package:room_scout/pages/HomePage.dart';
import 'package:room_scout/pages/NearbyPage.dart';
import 'package:room_scout/pages/SignInPage.dart';

class Home_NavigationPage extends StatefulWidget {
  // String userid;
  // String fullname;
  Home_NavigationPage({Key? key}) : super(key: key);

  // @override
  // AssociateHomePageState createState() => AssociateHomePageState();

  @override
  State<StatefulWidget> createState() {return Home_NavigationPageState();}

}

class Home_NavigationPageState extends State<Home_NavigationPage> {
  int _selectedTabIndex = 0;

  late List<Widget> _pages;
  @override
  void initState() {
    _pages = [
      HomePage(),
      NearbyPage(),
      SignInPage(),
      AboutusPage(),
    ];
    super.initState();
  }


  _changeIndex(int index) {
    setState(() {
      _selectedTabIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Center(child: _pages[_selectedTabIndex]),
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: _selectedTabIndex,
          selectedItemColor: Color(0xFFfd5352),
          onTap: _changeIndex,
          type: BottomNavigationBarType.fixed,
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.home),
              label: ("Stays"),
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.near_me),
              label: ("Map view"),
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.login),
              label: ("Login"),
            ),
            BottomNavigationBarItem(
              icon: Icon(FontAwesomeIcons.info),
              label: ("About us"),
            ),
          ],
        ),

    );
  }
}