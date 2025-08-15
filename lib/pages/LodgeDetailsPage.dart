import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_phone_direct_caller/flutter_phone_direct_caller.dart';
import 'package:get_it/get_it.dart';
import 'package:room_scout/Models/AllLodges.dart';
import 'package:room_scout/Models/Facilities.dart';
import 'package:room_scout/Services/NetworkHelper.dart';
import 'package:room_scout/animation/ScaleRoute.dart';
import 'package:room_scout/pages/FoodOrderPage.dart';
import 'package:room_scout/pages/LodgePhotoGallery.dart';
import 'package:room_scout/pages/ProvinceLodgesPage.dart';
import 'package:room_scout/pages/ReservationPage.dart';
import 'package:room_scout/widgets/LodgeFacilitiesWidget.dart';
import 'package:room_scout/widgets/LodgeRoomRatesWidget.dart';
import 'package:room_scout/widgets/ProvinceMenus.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:url_launcher/url_launcher_string.dart';
import 'package:whatsapp_unilink/whatsapp_unilink.dart';
import 'package:url_launcher/url_launcher.dart';

class LodgeDetailsPage extends StatefulWidget {
  final AllLodges value;

  const LodgeDetailsPage({Key? key, required this.value}) : super(key: key);

  @override
  _LodgeDetailsPageState createState() => _LodgeDetailsPageState();
}

class _LodgeDetailsPageState extends State<LodgeDetailsPage> {
  String Phonenumber = "";

  double latitude = 0;
  double longitude = 0;

  @override
  void initState() {
    super.initState();
    Phonenumber = widget.value.PhoneNumber;
    latitude = widget.value.Latitude;
    longitude = widget.value.Longitude;
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 4,
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Color(0xFFFAFAFA),
          elevation: 0,
          leading: IconButton(
            icon: Icon(
              Icons.arrow_back_ios,
              color: Color(0xFF3a3737),
            ),
            onPressed: () => Navigator.of(context).pop(),
          ),
          /*
          actions: <Widget>[
            IconButton(
                icon: Icon(
                  Icons.menu,
                  color: Color(0xFF3a3737),
                ),
                onPressed: () {
                  Navigator.push(context, ScaleRoute(page: ProvinceLodgesPage()));
                })
          ],
          */
          systemOverlayStyle: SystemUiOverlayStyle.dark,
        ),
        body: Container(
          padding: EdgeInsets.only(
            left: 15,
            right: 15,
          ),
          child: Column(
            // mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: <Widget>[
              Card(
                semanticContainer: true,
                clipBehavior: Clip.antiAliasWithSaveLayer,
                child: Image.network(widget.value.LodgeLogo,
                    height: 200, fit: BoxFit.fill),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(3.0),
                ),
                elevation: 2,
                margin: EdgeInsets.all(5),
              ),
              /*  Container(
                height: 150,
                child:FoodDetailsSlider(
                    slideImage1: "assets/images/bestfood/ic_best_food_8.jpeg",
                    slideImage2: "assets/images/bestfood/ic_best_food_9.jpeg",
                    slideImage3: "assets/images/bestfood/ic_best_food_10.jpeg"),
              ),*/
              Text(
                widget.value.LodgeName,
                style: TextStyle(
                    fontSize: 20,
                    color: Color(0xFF3a3a3b),
                    fontWeight: FontWeight.w500),
              ),

              // LodgeTitleWidget(
              //     productName: "Grilled Salmon",
              //     productPrice: "\$96.00",
              //     productHost: "pizza hut"),
              // SizedBox(
              //   height: 15,
              // ),
              MakeReservationButton(),

              PreferredSize(
                preferredSize: Size.fromHeight(1.0),
                child: TabBar(
                  labelColor: Color(0xFFfd3f40),
                  indicatorColor: Color(0xFFfd3f40),
                  unselectedLabelColor: Color(0xFFa4a1a1),
                  indicatorSize: TabBarIndicatorSize.label,
                  labelStyle: TextStyle(
                    fontWeight: FontWeight.w500,
                  ),
                  tabs: [
                    Tab(
                      text: 'About Us',
                    ),
                    Tab(
                      text: 'Facilities',
                    ),
                    Tab(
                      text: 'Rates',
                    ),
                    Tab(
                      text: 'Contacts',
                    ),
                  ], // list of tabs
                ),
              ),
              Container(
                height: MediaQuery.of(context).size.height * 0.4,
                child: TabBarView(
                  children: [
                    SingleChildScrollView(
                      scrollDirection: Axis.vertical,
                      child: Container(
                        color: Colors.white24,
                        child: Text(
                          widget.value.LodgeAbout,
                          style: TextStyle(
                              fontSize: 14.0,
                              color: Colors.black87,
                              fontWeight: FontWeight.w400,
                              height: 1.50),
                          textAlign: TextAlign.justify,
                        ),
                      ),
                    ),
                    LodgeFacilitiesWidget(),
                    LodgeRoomratesWidget(),
                    SingleChildScrollView(
                      scrollDirection: Axis.vertical,
                      child: Column(
                        children: [
                          GestureDetector(
                            onTap: () async {
                              showDialog(
                                context: context,
                                builder: (BuildContext context) {
                                  return AlertDialog(
                                    title: Text(
                                      "WARNING!",
                                      style: TextStyle(
                                        fontSize: 16,
                                      ),
                                    ),
                                    content: Text(
                                      "By proceeding to Google Map",
                                      style: TextStyle(
                                          fontSize: 14,
                                          color: Color(0xFF3a3a3b),
                                          fontWeight: FontWeight.w400),
                                    ),
                                    actions: <Widget>[
                                      TextButton(
                                        onPressed: () {
                                          openMap();
                                        },
                                        child: Text('Proceed'),
                                      ),
                                      TextButton(
                                        onPressed: () {
                                          Navigator.of(context).pop();
                                        },
                                        child: Text('Close'),
                                      )
                                    ],
                                  );
                                },
                              );
                              // openMap();
                            },
                            child: Container(
                              alignment: Alignment.center,
                              width: double.infinity,
                              height: 80,
                              decoration: BoxDecoration(boxShadow: [
                                BoxShadow(
                                  color: Color(0xFFfae3e2).withOpacity(0.1),
                                  spreadRadius: 1,
                                  blurRadius: 1,
                                  offset: Offset(0, 1),
                                ),
                              ]),
                              child: Card(
                                color: Colors.white,
                                elevation: 1,
                                shape: RoundedRectangleBorder(
                                  borderRadius: const BorderRadius.all(
                                    Radius.circular(5.0),
                                  ),
                                ),
                                child: Container(
                                  alignment: Alignment.center,
                                  padding: EdgeInsets.only(
                                      left: 10, right: 30, top: 10, bottom: 10),
                                  child: Row(
                                    children: <Widget>[
                                      Flexible(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: <Widget>[
                                            MergeSemantics(
                                              child: Row(
                                                children: <Widget>[
                                                  IconButton(
                                                      icon: Icon(
                                                        Icons.location_on,
                                                        color:
                                                            Color(0xFF3a3737),
                                                      ),
                                                      onPressed: () {
                                                        Navigator.push(
                                                            context,
                                                            ScaleRoute(
                                                                page:
                                                                    FoodOrderPage()));
                                                      }),
                                                  Flexible(
                                                    child: Text(
                                                      widget.value
                                                          .LocationAddress,
                                                      maxLines: 2,
                                                      // overflow: TextOverflow.clip,
                                                      softWrap: true,
                                                      style: TextStyle(
                                                          fontSize: 16,
                                                          color:
                                                              Color(0xFF3a3a3b),
                                                          fontWeight:
                                                              FontWeight.w400),
                                                      textAlign: TextAlign.left,
                                                    ),
                                                  )
                                                ],
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),

                                      // ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ),
                          GestureDetector(
                            onTap: () async {
                              // const number = '+260977773244'; //set the number here
                              bool? res =
                                  await FlutterPhoneDirectCaller.callNumber(
                                      Phonenumber);
                            },
                            child: Container(
                              alignment: Alignment.center,
                              width: double.infinity,
                              height: 60,
                              decoration: BoxDecoration(boxShadow: [
                                BoxShadow(
                                  color: Color(0xFFfae3e2).withOpacity(0.1),
                                  spreadRadius: 1,
                                  blurRadius: 1,
                                  offset: Offset(0, 1),
                                ),
                              ]),
                              child: Card(
                                color: Colors.white,
                                elevation: 1,
                                shape: RoundedRectangleBorder(
                                  borderRadius: const BorderRadius.all(
                                    Radius.circular(5.0),
                                  ),
                                ),
                                child: Container(
                                  alignment: Alignment.center,
                                  padding: EdgeInsets.only(
                                      left: 10, right: 30, top: 10, bottom: 10),
                                  child: Row(
                                    children: <Widget>[
                                      IconButton(
                                          icon: Icon(
                                            Icons.phone,
                                            color: Color(0xFF3a3737),
                                          ),
                                          onPressed: () async {}),
                                      Text(
                                        widget.value.PhoneNumber,
                                        style: TextStyle(
                                            fontSize: 16,
                                            color: Color(0xFF3a3a3b),
                                            fontWeight: FontWeight.w400),
                                        textAlign: TextAlign.left,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ),
                          GestureDetector(
                            onTap: () async {
                              final link = WhatsAppUnilink(
                                phoneNumber: Phonenumber,
                                text:
                                    "Hey! I'm inquiring about the accommodation listing",
                              );
                              await launchUrlString('$link');
                            },
                            child: Container(
                              alignment: Alignment.center,
                              width: double.infinity,
                              height: 60,
                              decoration: BoxDecoration(boxShadow: [
                                BoxShadow(
                                  color: Color(0xFFfae3e2).withOpacity(0.1),
                                  spreadRadius: 1,
                                  blurRadius: 1,
                                  offset: Offset(0, 1),
                                ),
                              ]),
                              child: Card(
                                color: Colors.white,
                                elevation: 1,
                                shape: RoundedRectangleBorder(
                                  borderRadius: const BorderRadius.all(
                                    Radius.circular(5.0),
                                  ),
                                ),
                                child: Container(
                                  alignment: Alignment.center,
                                  padding: EdgeInsets.only(
                                      left: 10, right: 30, top: 10, bottom: 10),
                                  child: Row(
                                    children: <Widget>[
                                      IconButton(
                                          icon: Icon(
                                            Icons.message,
                                            color: Color(0xFF3a3737),
                                          ),
                                          onPressed: () {}),
                                      Text(
                                        widget.value.PhoneNumber,
                                        style: TextStyle(
                                            fontSize: 16,
                                            color: Color(0xFF3a3a3b),
                                            fontWeight: FontWeight.w400),
                                        textAlign: TextAlign.left,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ),
                          Container(
                            alignment: Alignment.center,
                            width: double.infinity,
                            height: 60,
                            decoration: BoxDecoration(boxShadow: [
                              BoxShadow(
                                color: Color(0xFFfae3e2).withOpacity(0.1),
                                spreadRadius: 1,
                                blurRadius: 1,
                                offset: Offset(0, 1),
                              ),
                            ]),
                            child: Card(
                              color: Colors.white,
                              elevation: 1,
                              shape: RoundedRectangleBorder(
                                borderRadius: const BorderRadius.all(
                                  Radius.circular(5.0),
                                ),
                              ),
                              child: Container(
                                alignment: Alignment.center,
                                padding: EdgeInsets.only(
                                    left: 10, right: 30, top: 10, bottom: 10),
                                child: Row(
                                  children: <Widget>[
                                    IconButton(
                                        icon: Icon(
                                          Icons.email,
                                          color: Color(0xFF3a3737),
                                        ),
                                        onPressed: () {
                                          Navigator.push(
                                              context,
                                              ScaleRoute(
                                                  page: FoodOrderPage()));
                                        }),
                                    Text(
                                      widget.value.Email,
                                      style: TextStyle(
                                          fontSize: 13,
                                          color: Color(0xFF3a3a3b),
                                          fontWeight: FontWeight.w400),
                                      textAlign: TextAlign.left,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              BottomMenu(),
            ],
          ),
        ),
      ),
    );
  }

  void openMap() async {
    String googleMapsUrl =
        'https://www.google.com/maps/search/?api=1&query=$latitude,$longitude';
    try {
      await launch(googleMapsUrl);
    } catch (e) {
      throw 'Could not launch $googleMapsUrl: $e';
    }
  }
}

// class LodgeTitleWidget extends StatelessWidget {
//   String productName;
//   String productPrice;
//   String productHost;
//
//   LodgeTitleWidget({
//     Key? key,
//     required this.productName,
//     required this.productPrice,
//     required this.productHost,
//   }) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       children: <Widget>[
//         Row(
//           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//           children: <Widget>[
//             Text(
//               productName,
//               style: TextStyle(
//                   fontSize: 20,
//                   color: Color(0xFF3a3a3b),
//                   fontWeight: FontWeight.w500),
//             ),
//             Text(
//               productPrice,
//               style: TextStyle(
//                   fontSize: 20,
//                   color: Color(0xFF3a3a3b),
//                   fontWeight: FontWeight.w500),
//             ),
//           ],
//         ),
//         SizedBox(
//           height: 5,
//         ),
//         Row(
//           children: <Widget>[
//             Text(
//               "by ",
//               style: TextStyle(
//                   fontSize: 16,
//                   color: Color(0xFFa9a9a9),
//                   fontWeight: FontWeight.w400),
//             ),
//             Text(
//               productHost,
//               style: TextStyle(
//                   fontSize: 16,
//                   color: Color(0xFF1f1f1f),
//                   fontWeight: FontWeight.w400),
//             ),
//           ],
//         )
//       ],
//     );
//   }
// }

class BottomMenu extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: <Widget>[
          // Column(
          //   children: <Widget>[
          //     Icon(
          //       Icons.bed_outlined,
          //       color: Color(0xFF23c58a),
          //       size: 20,
          //     ),
          //     SizedBox(
          //       height: 8,
          //     ),
          //     Text(
          //       "Rooms",
          //       style: TextStyle(
          //           fontSize: 14,
          //           color: Color(0xFFa9a9a9),
          //           fontWeight: FontWeight.w300),
          //     )
          //   ],
          // ),
          GestureDetector(
            onTap: () {
              Navigator.push(context, ScaleRoute(page: LodgeGalleryPage()));
            },
            child: Column(
              children: <Widget>[
                Icon(
                  Icons.image,
                  color: Color(0xFF23c58a),
                  size: 14,
                ),
                SizedBox(
                  height: 3,
                ),
                Text(
                  "Gallery",
                  style: TextStyle(
                      fontSize: 14,
                      color: Color(0xFFa9a9a9),
                      fontWeight: FontWeight.w300),
                )
              ],
            ),
          ),

          GestureDetector(
            onTap: () {
              Navigator.push(context, ScaleRoute(page: ReservationPage()));
            },
            child: Column(
              children: <Widget>[
                Icon(
                  Icons.save,
                  color: Color(0xFF23c58a),
                  size: 14,
                ),
                SizedBox(
                  height: 3,
                ),
                Text(
                  "Reservation",
                  style: TextStyle(
                      fontSize: 14,
                      color: Color(0xFFa9a9a9),
                      fontWeight: FontWeight.w300),
                )
              ],
            ),
          ),

          // Column(
          //   children: <Widget>[
          //     Icon(
          //       Icons.directions_bike,
          //       color: Color(0xFFe95959),
          //       size: 35,
          //     ),
          //     SizedBox(
          //       height: 15,
          //     ),
          //     Text(
          //       "Delivery",
          //       style: TextStyle(
          //           fontSize: 14,
          //           color: Color(0xFFa9a9a9),
          //           fontWeight: FontWeight.w300),
          //     )
          //   ],
          // ),
        ],
      ),
    );
  }
}

class MakeReservationButton extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[
          // IconButton(
          //   onPressed: () {},
          //   icon: Icon(Icons.remove),
          //   color: Colors.black,
          //   iconSize: 30,
          // ),
          InkWell(
            onTap: () {
              Navigator.push(context, ScaleRoute(page: ReservationPage()));
            },
            child: Container(
              width: 200.0,
              height: 45.0,
              decoration: new BoxDecoration(
                color: Color(0xFFfd2c2c),
                border: Border.all(color: Colors.white, width: 2.0),
                borderRadius: BorderRadius.circular(10.0),
              ),
              child: Center(
                child: Text(
                  'Make Reservation',
                  style: new TextStyle(
                      fontSize: 18.0,
                      color: Colors.white,
                      fontWeight: FontWeight.w400),
                ),
              ),
            ),
          ),
          // IconButton(
          //   onPressed: () {},
          //   icon: Icon(Icons.add),
          //   color: Color(0xFFfd2c2c),
          //   iconSize: 30,
          // ),
        ],
      ),
    );
  }
}

class DetailAbout extends StatelessWidget {
  late final AllLodges value;

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Text(
        value.LodgeAbout,
        style: TextStyle(
            fontSize: 14.0,
            color: Colors.black87,
            fontWeight: FontWeight.w400,
            height: 1.50),
        textAlign: TextAlign.justify,
      ),
    );
  }
}

class DetailContentMenu extends StatelessWidget {
  late final AllLodges value;

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Text(
        'Lorem ipsum, or lipsum as it is sometimes known, is dummy text used in laying out print, graphic or web designs. The passage is attributed to an unknown typesetter in the 15th century who is thought to have scrambled parts of Cicero\'s De Finibus Bonorum et Malorum for use in a type specimen book.',
        style: TextStyle(
            fontSize: 14.0,
            color: Colors.black87,
            fontWeight: FontWeight.w400,
            height: 1.50),
        textAlign: TextAlign.justify,
      ),
    );
  }
}
