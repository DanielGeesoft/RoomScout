import 'dart:async';

import 'package:flutter/material.dart';
import 'package:http/http.dart' show get;
import 'dart:convert';

import 'package:room_scout/Models/AllLodges.dart';
import 'package:room_scout/animation/ScaleRoute.dart';
import 'package:room_scout/pages/LodgeDetailsPage.dart';

class CustomListViewAllLodges extends StatelessWidget {
  final List<AllLodges> allLodges;

  CustomListViewAllLodges(this.allLodges, {Key? key}) : super(key: key);

  // CustomListViewProjects(this.projects,this.userid,this.fullname, {super.key});

  @override
  Widget build(context) {
    return Container(
      child: ListView.builder(
        shrinkWrap: true,
        itemCount: allLodges.length,
        itemBuilder: (context, int currentIndex) {
          return createViewItem(allLodges[currentIndex], context);
        },
      ),
    );
  }

  Widget createViewItem(AllLodges allLodges, BuildContext context) {
    return InkWell(
      onTap: () {
        //print(allLodges.ID);
        Navigator.push(
            context, ScaleRoute(page: LodgeDetailsPage(value: allLodges)));
      },
      child: Column(
        children: <Widget>[
          Container(
            padding: EdgeInsets.only(left: 10, right: 5, top: 5, bottom: 5),
            decoration: BoxDecoration(boxShadow: [
              /* BoxShadow(
                color: Color(0xFFfae3e2),
                blurRadius: 15.0,
                offset: Offset(0, 0.75),
              ),*/
            ]),
            child: Card(
              semanticContainer: true,
              clipBehavior: Clip.antiAliasWithSaveLayer,
              child: Image.network(
                allLodges.LodgeLogo,
                // width: 130,
                // height: 140,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10.0),
              ),
              elevation: 1,
              margin: EdgeInsets.all(5),
            ),
          ),
          Container(
            alignment: Alignment.bottomCenter,
            padding: EdgeInsets.only(left: 5, top: 5, right: 5),
            child: Text(allLodges.LodgeName + ' | ' + allLodges.Town,
                style: TextStyle(
                    color: Color(0xFF6e6e71),
                    fontSize: 14,
                    fontWeight: FontWeight.w600)),
          ),
        ],
      ),
    );
  }
}

//Future is n object representing a delayed computation.
// Future<List<Projects>> downloadJSON() async {
//   var jsonEndpoint = Uri.parse("https://cost.hatrasoft.net/Functions.php?getprojects&userID=2&search=");
//  // var url = Uri.parse('https://example.com');
//   final response = await get(jsonEndpoint);
//
//   if (response.statusCode == 200) {
//     List spacecrafts = json.decode(response.body);
//     return spacecrafts
//         .map((spacecraft) => Projects.fromJson(spacecraft))
//         .toList();
//   } else {
//     throw Exception('We were not able to successfully download the json data.');
//   }
// }
