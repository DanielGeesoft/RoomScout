
import 'package:flutter/material.dart';
import 'package:room_scout/Models/AllLodges.dart';
import 'package:room_scout/animation/ScaleRoute.dart';
import 'package:room_scout/pages/LodgeDetailsPage.dart';

class ProvinceLodgesTilesWidget extends StatelessWidget {
  final AllLodges allLodges;

  ProvinceLodgesTilesWidget({required this.allLodges});

  // SectionsTile({required this.sections});


  @override
  Widget build(BuildContext context) {
    return GestureDetector(
    onTap: () {
      Navigator.push(
          context, ScaleRoute(page: LodgeDetailsPage(value: allLodges)));
    },
      child: Container(
      width: double.infinity,
      height: 85,
      decoration: BoxDecoration(boxShadow: [
        BoxShadow(
          color: Color(0xFFfae3e2).withOpacity(0.3),
          spreadRadius: 1,
          blurRadius: 1,
          offset: Offset(0, 1),
        ),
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
            alignment: Alignment.center,
            padding: EdgeInsets.only(left: 5, right: 5, top: 10, bottom: 10),
            child: Row(
              mainAxisSize: MainAxisSize.max,
              children: <Widget>[
                Container(
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Center(
                        child: Image.network(
                          allLodges.LodgeLogo,
                          width: 110,
                          height: 100,
                        )),
                  ),
                ),
                Column(
                  mainAxisSize: MainAxisSize.max,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: <Widget>[
                    SizedBox(
                      height: 5,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: <Widget>[
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Container(
                              child: Text(
                                allLodges.LodgeName,
                                style: TextStyle(
                                    fontSize: 18,
                                    color: Color(0xFF3a3a3b),
                                    fontWeight: FontWeight.w400),
                                textAlign: TextAlign.left,
                              ),
                            ),
                            SizedBox(
                              height: 5,
                            ),
                            Container(
                              child: Text(
                                allLodges.Town +' | ' + allLodges.SuburbName,
                                style: TextStyle(
                                    fontSize: 15,
                                    color: Color(0xFF3a3a3b),
                                    fontWeight: FontWeight.w300),
                                textAlign: TextAlign.left,
                              ),
                            ),
                          ],
                        ),
                        // SizedBox(
                        //   width: 40,
                        // ),
                        // Container(
                        //   alignment: Alignment.centerRight,
                        //   child: Image.asset(
                        //     "assets/images/menus/ic_delete.png",
                        //     width: 25,
                        //     height: 25,
                        //   ),
                        // )
                      ],
                    ),
                    // Container(
                    //   margin: EdgeInsets.only(left: 20),
                    //   alignment: Alignment.centerRight,
                    //   child: AddToCartMenu(2),
                    // )
                  ],
                )
              ],
            ),
          )),
    ),
    );
  }
}