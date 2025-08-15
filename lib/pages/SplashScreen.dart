import 'package:flutter/material.dart';
import 'package:room_scout/pages/Home_Navigation.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({Key? key}) : super(key: key);

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(
        const Duration(seconds: 3),
            () => Navigator.pushReplacement(
            context, MaterialPageRoute(builder: (context) =>  Home_NavigationPage())));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffffffff),
      body: Column(
        children: [
          Expanded(
            child: Center(
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Image.asset(
                    "assets/images/menus/logo.png",
                    scale: 2.0,
                  ),
                )
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Text('2024 \u00a9 Geesoft Systems'),
          ),
        ],
      ),
      // body: Center(
      //   child: Padding(
      //     padding: const EdgeInsets.all(8.0),
      //     child: Image.asset(
      //       "assets/images/menus/logo.png",
      //       scale: 4.0,
      //     ),
      //   )
      // ),
    );
  }
}