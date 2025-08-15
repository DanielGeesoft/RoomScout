import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get_it/get_it.dart';
import 'package:room_scout/Services/NetworkHelper.dart';
import 'package:room_scout/animation/ScaleRoute.dart';
import 'package:room_scout/pages/SignInPage.dart';
import 'package:room_scout/widgets/BestReviewWidget.dart';
import 'package:room_scout/widgets/BottomNavBarWidget.dart';
import 'package:room_scout/widgets/PopularLodgesWidget.dart';
import 'package:room_scout/widgets/SearchWidget.dart';
import 'package:room_scout/widgets/ProvinceMenus.dart';




class FilterPage extends StatefulWidget {
  @override
  _FilterPageState createState() => _FilterPageState();
}
class _FilterPageState extends State<FilterPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0xFFFAFAFA),
        elevation: 0,
        title: Text(
          "Filter",
          style: TextStyle(
              color: Color(0xFF3a3737),
              fontSize: 16,
              fontWeight: FontWeight.w500),
        ),
        actions: <Widget>[
          IconButton(
              icon: Icon(
                Icons.sort,
                color: Color(0xFF3a3737),
              ),
              onPressed: () {Navigator.push(context, ScaleRoute(page: SignInPage()));})
        ], systemOverlayStyle: SystemUiOverlayStyle.dark,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: <Widget>[
            // SearchWidget(),
            ProvinceMenus(),
            // PopularLodgesWidget(),
            BestReviewWidget(),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavBarWidget(),
    );
  }
}
