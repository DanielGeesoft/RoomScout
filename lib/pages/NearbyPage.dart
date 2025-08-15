import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_phone_direct_caller/flutter_phone_direct_caller.dart';
import 'package:get_it/get_it.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:http/http.dart';
import 'package:room_scout/Models/AllLodges.dart';
import 'package:room_scout/Services/NetworkHelper.dart';
import 'package:room_scout/animation/ScaleRoute.dart';
import 'package:room_scout/pages/LodgeDetailsPage.dart';
import 'package:room_scout/pages/SignInPage.dart';
import 'package:room_scout/widgets/BestReviewWidget.dart';
import 'package:room_scout/widgets/BottomNavBarWidget.dart';
import 'package:room_scout/widgets/LodgeFacilitiesWidget.dart';
import 'package:room_scout/widgets/LodgeRoomRatesWidget.dart';
import 'package:room_scout/widgets/PopularLodgesWidget.dart';
import 'package:room_scout/widgets/SearchWidget.dart';
import 'package:room_scout/widgets/ProvinceMenus.dart';
import 'package:url_launcher/url_launcher_string.dart';
import 'package:whatsapp_unilink/whatsapp_unilink.dart';




class NearbyPage extends StatefulWidget {
  @override
  _NearbyPageState createState() => _NearbyPageState();
}
class _NearbyPageState extends State<NearbyPage> {

  GoogleMapController? mapController;
  List<Marker> markers = [];

  // URL to fetch JSON data
  String jsonUrl = 'https://api.jsoneditoronline.org/v1/docs/c31ac7b9e83846709b39fb856e8c0b26/data';

  // Function to fetch JSON data from the URL
  Future<void> fetchMarkers() async {
    BitmapDescriptor markerbitmap = await BitmapDescriptor.fromAssetImage(
      ImageConfiguration(),
      "assets/images/topmenu/locationpin.png",
    );
    // final response = await http.get(Uri.parse(jsonUrl));
    var jsonEndpoint = Uri.parse(jsonUrl);
    final response = await get(jsonEndpoint);

    if (response.statusCode == 200) {
      final jsonData = json.decode(response.body);
      // Assuming your JSON data is an array of marker objects
      List<dynamic> markerData = jsonData['markers'];

      setState(() {
        // Clear existing markers
        markers.clear();

        // Iterate over each marker data and add it to the markers list
        for (var marker in markerData) {
          markers.add(
            Marker(
              markerId: MarkerId(marker['ID'].toString()),
              position: LatLng(marker['Latitude'], marker['Longitude']),
              infoWindow: InfoWindow(
                title: marker['LodgeName'],
                snippet: marker['PhoneNumber'],
                  onTap: (){ Navigator.push(
                      context, ScaleRoute(page: DetailsPage(marker)));}
              ),
              icon: BitmapDescriptor.defaultMarkerWithHue(
                BitmapDescriptor.hueRose,),
              // icon: markerbitmap,
            ),
          );
        }
      });
    } else {
      throw Exception('Failed to load markers');
    }
  }

  @override
  void initState() {
    fetchMarkers(); // Fetch markers when the widget initializes
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0xFFFAFAFA),
        elevation: 0,
        title: Text(
          // "Would you like a place to stay?",
          "Would you like a place to stay?",
          style: TextStyle(
              color: Color(0xFF3a3737),
              fontSize: 16,
              fontWeight: FontWeight.w500),
        ),
        // actions: <Widget>[
        //   IconButton(
        //       icon: Icon(
        //         Icons.sort,
        //         color: Color(0xFF3a3737),
        //       ),
        //       onPressed: () {Navigator.push(context, ScaleRoute(page: SignInPage()));})
        // ], systemOverlayStyle: SystemUiOverlayStyle.dark,
      ),

      body: GoogleMap(
        onMapCreated: (controller) {
          mapController = controller;
        },
        initialCameraPosition: CameraPosition(
          target: LatLng(-15.40862, 28.29649), // Initial position of the map
          zoom: 6, // Initial zoom level
        ),
        markers: markers.toSet(), // Set of markers to be displayed on the map
      ),

    );
  }
}

class DetailsPage extends StatelessWidget {
  final Map<String, dynamic> markerData;

  DetailsPage(this.markerData);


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
                child: Image.network(markerData['LodgeLogo'],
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
                markerData['LodgeName'],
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
                          markerData['LodgeAbout'],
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
                            /*  showDialog(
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
                                      "By proceeding you will leave Room Scout and open Google Map",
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
                              */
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
                                                        // Navigator.push(
                                                        //     context,
                                                        //     ScaleRoute(
                                                        //         page:
                                                        //         FoodOrderPage()));
                                                      }),
                                                  Flexible(
                                                    child: Text(
                                                      markerData['LocationAddress'],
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
                                  markerData['PhoneNumber']);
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
                                        markerData['PhoneNumber'],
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
                                phoneNumber: markerData['PhoneNumber'],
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
                                        markerData['PhoneNumber'],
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
                                          // Navigator.push(
                                          //     context,
                                          //     ScaleRoute(
                                          //         page: FoodOrderPage()));
                                        }),
                                    Text(
                                      markerData['Email'],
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
}

