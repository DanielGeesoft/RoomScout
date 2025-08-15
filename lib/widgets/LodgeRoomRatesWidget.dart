import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:room_scout/Models/AllLodges.dart';
import 'package:room_scout/Models/Facilities.dart';
import 'package:room_scout/Models/RoomRates.dart';
import 'package:room_scout/Services/NetworkHelper.dart';
import 'package:room_scout/widgets/AllLodgesJson.dart';
import 'package:room_scout/widgets/loading_widget.dart';

class LodgeRoomratesWidget extends StatefulWidget {
  @override
  _LodgeRoomratesWidgetState createState() => _LodgeRoomratesWidgetState();
}

class _LodgeRoomratesWidgetState extends State<LodgeRoomratesWidget> {

  NetworkService get service => GetIt.instance<NetworkService>();

  @override
  Widget build(BuildContext context) {

    return SizedBox(
      // height: 500,
      height: MediaQuery.of(context).size.height*0.7,
      width: double.infinity,
      child: Column(
        children: <Widget>[
          Expanded(
            child: FutureBuilder<List<RoomRates>>(
              future:service.downloadJSONLodgeRoomRatesList(),
              builder: (context, snapshot) {
                if (snapshot.hasData) {
                  List<RoomRates>? roomrates = snapshot.data;
                  return LodgeRoomRatesWidgetItems(roomrates!,);
                } else if (snapshot.hasError) {
                  return Text('${snapshot.error}');
                }
                //return  a circular progress indicator.
                return LoadingView();
              },
            ),
          )
        ],
      ),
    );
  }
}

class LodgeRoomRatesWidgetItems extends StatelessWidget {

  late final List<RoomRates> roomrates;

  LodgeRoomRatesWidgetItems(this.roomrates, {Key? key}) : super(key: key);

  @override
  Widget build(context) {
    return Container(
      child: ListView.builder(
        shrinkWrap: true,
        itemCount: roomrates.length,
        itemBuilder: (context, int currentIndex) {
          return createViewItem(roomrates[currentIndex], context);
        },
      ),
    );
  }

  @override
  Widget createViewItem(RoomRates roomrates, BuildContext context) {
    return InkWell(
      onTap: () {
        // Show the dialog when the button is pressed
        showDialog(
          context: context,
          builder: (BuildContext context) {
            return AlertDialog(
                title: Text(roomrates.RoomType,
                style: TextStyle(
                fontSize: 16,),),
                content: Text(roomrates.RoomDecription,
                  style: TextStyle(
                      fontSize: 14,
                      color: Color(0xFF3a3a3b),
                      fontWeight: FontWeight.w400),),
                actions: <Widget>[
              TextButton(
                onPressed: () {
                  // Close the dialog when the "Close" button is pressed
                  Navigator.of(context).pop();
                },
                child: Text('Close'),
              )
                ],
            );
          },
        );
      },
      child: Container(
        alignment: Alignment.center,
        width: double.infinity,
        // height: 150,
        decoration: BoxDecoration(boxShadow: [
          BoxShadow(
            color: Color(0xFFfae3e2).withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 1,
            offset: Offset(0, 1),
          ),
        ]),
        child: SingleChildScrollView(
          scrollDirection: Axis.vertical,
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
                  left: 25, right: 30, top: 10, bottom: 10),
              child: Column(
                children: <Widget>[
                  SizedBox(
                    height: 15,
                  ),
                  Row(
                    mainAxisAlignment:
                    MainAxisAlignment.spaceBetween,
                    children: <Widget>[
                      Text(
                        roomrates.RoomType,
                        style: TextStyle(
                            fontSize: 15,
                            color: Color(0xFF3a3a3b),
                            fontWeight: FontWeight.w400),
                        textAlign: TextAlign.left,
                      ),
                      Text(
                        roomrates.RateAmount,
                        style: TextStyle(
                            fontSize: 15,
                            color: Color(0xFF3a3a3b),
                            fontWeight: FontWeight.w400),
                        textAlign: TextAlign.left,
                      )
                    ],
                  ),
                  SizedBox(
                    height: 15,
                  ),
                  Row(
                    mainAxisAlignment:
                    MainAxisAlignment.spaceBetween,
                    children: <Widget>[
                      Text(
                        'Rooms Available',
                        style: TextStyle(
                            fontSize: 13,
                            color: Color(0xFF0AB30F),
                            fontWeight: FontWeight.w400),
                        textAlign: TextAlign.left,
                      ),
                      Text(
                        roomrates.RoomsAvailable,
                        style: TextStyle(
                            fontSize: 13,
                            color: Color(0xFF0AB30F),
                            fontWeight: FontWeight.w400),
                        textAlign: TextAlign.right,
                      )
                    ],
                  ),

                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

