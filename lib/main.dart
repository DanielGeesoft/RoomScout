import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:room_scout/Services/NetworkHelper.dart';
import 'package:room_scout/pages/HomePage.dart';
import 'package:room_scout/pages/Home_Navigation.dart';
import 'package:room_scout/pages/SplashScreen.dart';

void setupLocatorService(){
  GetIt.instance.registerLazySingleton(() =>NetworkService());
  GetIt.instance<NetworkService>();
}

// void main() => runApp(MaterialApp(
//   debugShowCheckedModeBanner: false,
//   theme: ThemeData(fontFamily: 'Roboto', hintColor: Color(0xFFd0cece)),
//   home: HomePage(),
// )
// );


void main() {
  runApp(MaterialApp(
    debugShowCheckedModeBanner: false,
    theme: ThemeData(fontFamily: 'Roboto', hintColor: Color(0xFFd0cece)),
    // home: Home_NavigationPage(),
    home: SplashScreen(),
    // HomePage(),
  )
  );
  setupLocatorService();
}