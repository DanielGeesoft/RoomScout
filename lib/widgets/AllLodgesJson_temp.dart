import 'dart:async';

import 'package:flutter/material.dart';
import 'package:http/http.dart' show get;
import 'dart:convert';

import 'package:room_scout/Models/AllLodges.dart';
import 'package:room_scout/animation/ScaleRoute.dart';
import 'package:room_scout/pages/LodgeDetailsPage.dart';

class CustomListViewAllLodges_temp extends StatelessWidget {
  final List<AllLodges> allLodges;

  CustomListViewAllLodges_temp(this.allLodges,{Key? key}) : super(key: key);

  // CustomListViewProjects(this.projects,this.userid,this.fullname, {super.key});

  @override
  Widget build(context) {
    return Container(
    child: ListView.builder(
      scrollDirection: Axis.horizontal,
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
        // Navigator.push(context, ScaleRoute(page: LodgeDetailsPage()));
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
                color: Colors.white,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: const BorderRadius.all(
                    Radius.circular(5.0),
                  ),
                ),
                child: Container(
                  width: 170,
                  height: 210,
                  child: Column(
                    children: <Widget>[
                      Stack(
                        children: <Widget>[
                          Align(
                            alignment: Alignment.topRight,
                            child: Container(
                              alignment: Alignment.topRight,
                              width: double.infinity,
                              padding: EdgeInsets.only(right: 5, top: 5),
                              child: Container(
                                height: 28,
                                width: 28,
                                decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: Colors.white70,
                                    boxShadow: [
                                      BoxShadow(
                                        color: Color(0xFFfae3e2),
                                        blurRadius: 25.0,
                                        offset: Offset(0.0, 0.75),
                                      ),
                                    ]),
                                // child: Icon(
                                //   Icons.favorite,
                                //   color: Color(0xFFfb3132),
                                //   size: 16,
                                // ),
                              ),
                            ),
                          ),
                          Align(
                            alignment: Alignment.centerLeft,
                            child: Center(
                                child: Image.network(
                                  allLodges.LodgeLogo,
                                  width: 130,
                                  height: 140,
                                )
                            ),
                          )
                        ],
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: <Widget>[
                          Container(
                            alignment: Alignment.centerLeft,
                            padding: EdgeInsets.only(left: 5, top: 5),
                            child: Text(allLodges.LodgeName,
                                style: TextStyle(
                                    color: Color(0xFF6e6e71),
                                    fontSize: 14,
                                    fontWeight: FontWeight.w500)),
                          ),
                          Container(
                            alignment: Alignment.topRight,
                            padding: EdgeInsets.only(right: 5),
                            child: Container(
                              height: 28,
                              width: 28,
                              decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: Colors.white70,
                                  boxShadow: [
                                    BoxShadow(
                                      color: Color(0xFFfae3e2),
                                      blurRadius: 25.0,
                                      offset: Offset(0.0, 0.75),
                                    ),
                                  ]),
                              // child: Icon(
                              //   Icons.near_me,
                              //   color: Color(0xFFfb3132),
                              //   size: 16,
                              // ),
                            ),
                          ),
                        ],
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: <Widget>[
                          // Row(
                          //   mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          //   children: <Widget>[
                          //     Container(
                          //       alignment: Alignment.topLeft,
                          //       padding: EdgeInsets.only(left: 5, top: 5),
                          //       child: Text("available",
                          //           style: TextStyle(
                          //               color: Color(0xFF6e6e71),
                          //               fontSize: 10,
                          //               fontWeight: FontWeight.w400)),
                          //     ),
                          //
                          //   ],
                          // ),
                          // Container(
                          //   alignment: Alignment.bottomLeft,
                          //   padding: EdgeInsets.only(left: 5, top: 5, right: 5),
                          //   child: Text('From  \K' +,
                          //       style: TextStyle(
                          //           color: Color(0xFF6e6e71),
                          //           fontSize: 12,
                          //           fontWeight: FontWeight.w600)),
                          // )
                        ],
                      )
                    ],
                  ),
                )),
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
