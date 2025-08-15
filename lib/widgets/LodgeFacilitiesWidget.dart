import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:room_scout/Models/AllLodges.dart';
import 'package:room_scout/Models/Facilities.dart';
import 'package:room_scout/Services/NetworkHelper.dart';
import 'package:room_scout/widgets/AllLodgesJson.dart';
import 'package:room_scout/widgets/loading_widget.dart';

class LodgeFacilitiesWidget extends StatefulWidget {
  @override
  _LodgeFacilitiesWidgetState createState() => _LodgeFacilitiesWidgetState();
}

class _LodgeFacilitiesWidgetState extends State<LodgeFacilitiesWidget> {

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
            child: FutureBuilder<List<Facilities>>(
              future:service.downloadJSONLodgeFacilitiesList(),
              builder: (context, snapshot) {
                if (snapshot.hasData) {
                  List<Facilities>? facilities = snapshot.data;
                  return LodgeFacilitiesWidgetItems(facilities!,);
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

class LodgeFacilitiesWidgetItems extends StatelessWidget {

  late final List<Facilities> facilities;

  LodgeFacilitiesWidgetItems(this.facilities, {Key? key}) : super(key: key);

  @override
  Widget build(context) {
    return Container(
      child: GridView.builder(
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3, // Number of columns
          crossAxisSpacing: 11.0, // Spacing between columns
          mainAxisSpacing: 11.0, // Spacing between rows
        ),
        itemCount: facilities.length,
        itemBuilder: (context, int currentIndex) {
          return createViewItem(facilities[currentIndex], context);
        },
      ),
    );
    // return Container(
    //   child: ListView.builder(
    //     shrinkWrap: true,
    //     itemCount: facilities.length,
    //     itemBuilder: (context, int currentIndex) {
    //       return createViewItem(facilities[currentIndex], context);
    //     },
    //   ),
    // );
  }

  @override
  Widget createViewItem(Facilities facilities, BuildContext context) {
    return InkWell(
      onTap: () {
        // Show the dialog when the button is pressed
        showDialog(
          context: context,
          builder: (BuildContext context) {
            return AlertDialog(
              title: Text(facilities.Facility,
                style: TextStyle(
                  fontSize: 16,),),
              content: Text(facilities.FacilityDescription,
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
      child: Column(
        children: <Widget>[
          SingleChildScrollView(
            // scrollDirection: Axis.vertical,
            child: Container(
              alignment: Alignment.center,
              // width: double.infinity,
              width: 100,
              height: 100,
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
                      left: 10, right: 10, top: 10, bottom: 10),
                  child: Column(
                    children: <Widget>[
                      Container(
                        alignment: Alignment.center,
                        child: Image.network(
                          facilities.FacilityImage,
                          width: 50,
                          height: 50,
                        ),
                      ),
                      Text(
                        facilities.Facility,
                        style: TextStyle(
                            fontSize: 14,
                            color: Color(0xFF3a3a3b),
                            fontWeight: FontWeight.w400),
                        textAlign: TextAlign.left,
                      )
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

