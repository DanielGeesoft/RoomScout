import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get_it/get_it.dart';
import 'package:http/http.dart';
import 'package:room_scout/Services/NetworkHelper.dart';
import 'package:room_scout/animation/ScaleRoute.dart';
import 'package:room_scout/pages/ProvinceLodgesPage.dart';
import 'package:room_scout/pages/SignInPage.dart';
import 'package:room_scout/widgets/BestReviewWidget.dart';
import 'package:room_scout/widgets/BottomNavBarWidget.dart';
import 'package:room_scout/widgets/PopularLodgesWidget.dart';
import 'package:room_scout/widgets/SearchWidget.dart';
import 'package:room_scout/widgets/ProvinceMenus.dart';




class HomePage extends StatefulWidget {

  @override
  _HomePageState createState() => _HomePageState();
}
class _HomePageState extends State<HomePage> {

  List<dynamic> _dropdownItems =  [];
  dynamic _selectedItem;

  @override
  void initState() {
    super.initState();
    fetchProvinces();
  }

  Future<void> fetchProvinces() async {
    // final response = await http.get(Uri.parse('YOUR_JSON_URL'));
    var jsonEndpoint = Uri.parse(
        "https://api.jsoneditoronline.org/v1/docs/78d0bfdaba574428825fc71a2a00538b/data");
    final response = await get(jsonEndpoint);
    if (response.statusCode == 200) {
      setState(() {
        _dropdownItems = json.decode(response.body);
      });
    } else {
      throw Exception('Failed to load data');
    }
  }

  @override
  Widget build(BuildContext context) {

    String defaultFontFamily = 'Roboto-Light.ttf';
    double defaultFontSize = 14;
    double defaultIconSize = 17;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0xFFFAFAFA),
        elevation: 0,
        title: Text(
          "choose prefered province...",
          style: TextStyle(
              color: Color(0xFF3a3737),
              fontSize: 16,
              fontWeight: FontWeight.w500),
        ),
        /*
        actions: <Widget>[
          IconButton(
              icon: Icon(
                Icons.sort,
                color: Color(0xFF3a3737),
              ),
              onPressed: () {Navigator.push(context, ScaleRoute(page: SignInPage()));})
        ], systemOverlayStyle: SystemUiOverlayStyle.dark,
        */
      ),
      body: SingleChildScrollView(
        child: Column(
          children: <Widget>[
            DropdownButtonFormField(
              value: _selectedItem,
              items: _dropdownItems
                  .map<DropdownMenuItem<dynamic>>((item) {
                return DropdownMenuItem<dynamic>(
                  // value: item,
                  value: item['ID'],
                  child: Text(item['Province']), // Assuming 'name' is the key you want to display
                );
              }).toList(),
              onChanged: (newValue) {
                setState(() {
                  _selectedItem = newValue;
                });
                Navigator.push(context, ScaleRoute(page: ProvinceLodgesPage( ProvinceID: _selectedItem,)));
                // print(_dropdownItems[0]["Province"],);
                // print('Text: ${newValue['Province']}');
              },
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius:
                  BorderRadius.all(Radius.circular(10.0)),
                  borderSide: BorderSide(
                    width: 0,
                    style: BorderStyle.none,
                  ),
                ),
                filled: true,
                prefixIcon: Icon(
                  Icons.location_on,
                  color: Color(0xFF666666),
                  size: defaultIconSize,
                ),
                fillColor: Color(0xFFF2F3F5),
                hintStyle: TextStyle(
                    color: Color(0xFF666666),
                    fontFamily: defaultFontFamily,
                    fontSize: defaultFontSize),
                hintText: "Select a Province",
              ),
            ),
            // SearchWidget(),
            // ProvinceMenus(),
            // PopularLodgesWidget(),
            BestReviewWidget(),
          ],
        ),
      ),
      // bottomNavigationBar: BottomNavBarWidget(),
    );
  }
}
