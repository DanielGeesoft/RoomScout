import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:get_it/get_it.dart';
import 'package:room_scout/Models/AllLodges.dart';
import 'package:room_scout/Services/NetworkHelper.dart';
import 'package:room_scout/widgets/ProvinceLodgesTilesWidget.dart';
import 'package:room_scout/widgets/SearchWidget.dart';
import 'package:room_scout/widgets/loading_widget.dart';

class ProvinceLodgesPage extends StatefulWidget {

  int ProvinceID;

  ProvinceLodgesPage({required this.ProvinceID,});

  @override
  _ProvinceLodgesPageState createState() => _ProvinceLodgesPageState();
}

class _ProvinceLodgesPageState extends State<ProvinceLodgesPage> {

  String selectedOptionId = '';
  String selectedOptionName = '';

  Future<List> fetchOptions() async {
    // Simulating fetching JSON data (replace with your actual method to fetch data)
    String jsonString = '[{"id": "1", "name": "Hotel"}, {"id": "2", "name": "Lodge"}, {"id": "3", "name": "Bed & Breakfast"},'
        '{"id": "4", "name": "Boarding House"},{"id": "5", "name": "Furnished Apartment"},{"id": "6", "name": "Event Center"},{"id": "7", "name": "Camping"}]';

    List<dynamic> data = jsonDecode(jsonString);
    // List options = data.map((item) => item['name']).toList();
    return List<Map<String, dynamic>>.from(data);
    // return options;
  }


  int counter = 3;

  List<AllLodges> _users = <AllLodges>[];
  List<AllLodges> _usersDisplay = <AllLodges>[];

  bool _isLoading = true;

  NetworkService get service => GetIt.instance<NetworkService>();

  @override
  void initState() {
    super.initState();
    service.downloadJSONAllLodgesList().then((value) {
      setState(() {
        _isLoading = false;
        _users.addAll(value);
        _usersDisplay = _users;
        print(_usersDisplay.length);

      });
    });
  }



  @override
  Widget build(BuildContext context) {
    return Scaffold(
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

          actions: <Widget>[
            IconButton(
                icon: Icon(
                  Icons.sort,
                  color: Color(0xFF3a3737),
                ),
                onPressed: () async {
                  List options = await fetchOptions();
                  showDialog(
                    context: context,
                    builder: (BuildContext context) {
                      return AlertDialog(
                        title: Text('Select what you are looking for',
                          style: TextStyle(
                              color: Color(0xFF3a3737),
                              fontWeight: FontWeight.w600,
                              fontSize: 15),),
                        content: StatefulBuilder(
                          builder: (BuildContext context, StateSetter setState) {
                            return Column(
                              mainAxisSize: MainAxisSize.min,
                              children: <Widget>[
                                for (var option in options)
                                  RadioListTile<String>(
                                    title: Text(option['name']),
                                    value: option['id'],
                                    groupValue: selectedOptionId,
                                    onChanged: (String? value) {
                                      setState(() {
                                        selectedOptionId = value!;
                                        selectedOptionName = option['name'];
                                        print(value);
                                      });
                                    },
                                  ),
                              ],
                            );
                          },
                        ),
                        actions: <Widget>[
                          TextButton(
                            onPressed: () {
                              Navigator.of(context).pop();
                            },
                            child: Text('OK'),
                          ),
                        ],
                      );
                    },
                  );
                }
                )
          ],

          systemOverlayStyle: SystemUiOverlayStyle.dark,
          title: Center(
            child: Text(
              "Accomodation Available",
              style: TextStyle(
                  color: Color(0xFF3a3737),
                  fontWeight: FontWeight.w600,
                  fontSize: 18),
              textAlign: TextAlign.center,
            ),
          ),
        ),
        body: SafeArea(
          child: Container(
            padding: EdgeInsets.all(15),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                // Container(
                //   padding: EdgeInsets.only(left: 5),
                //     child: SearchWidget(),
                // ),
                // SizedBox(
                //   height: 10,
                // ),
                Expanded(
                  child: ListView.builder(
                    itemBuilder: (context, index) {
                      if (!_isLoading) {
                        return index == 0 ? _searchBar() : ProvinceLodgesTilesWidget(allLodges: this._usersDisplay[index - 1]);
                      } else {
                        return LoadingView();
                      }
                    },
                    itemCount: _usersDisplay.length + 1,
                  ),
                ),
                // CartItem(
                //     productName: "Grilled Salmon",
                //     productPrice: "\$96.00",
                //     productImage: "ic_popular_food_1",
                //     productCartQuantity: "2"),

              ],
            ),
          ),
        ));
  }

  _searchBar() {
    return Padding(
      padding: EdgeInsets.all(12.0),
      child: TextField(
        autofocus: false,
        onChanged: (searchText) {
          searchText = searchText.toLowerCase();
          setState(() {
            _usersDisplay = _users.where((u) {
              var lName = u.LodgeName.toLowerCase();
              var lTown = u.Town.toLowerCase();
              var lSuburb = u.SuburbName.toLowerCase();
              var lAtype = u.AccomodationType.toLowerCase();
              return lName.contains(searchText) || lTown.contains(searchText) || lSuburb.contains(searchText) || lAtype.contains(searchText);
            }).toList();
          });
        },
        // controller: _textController,
        decoration: InputDecoration(
          border: OutlineInputBorder(
            borderRadius: BorderRadius.all(Radius.circular(5.0)),
            borderSide: BorderSide(
              width: 0,
              color: Color(0xFFfb3132),
              style: BorderStyle.none,
            ),
          ),
          filled: true,
          prefixIcon: Icon(
            Icons.search,
            color: Color(0xFFfb3132),
          ),
          fillColor: Color(0xFFFAFAFA),
          // suffixIcon: Icon(Icons.sort,color: Color(0xFFfb3132),),
          hintStyle: new TextStyle(color: Color(0xFFd0cece), fontSize: 15),
          hintText: "search...",
        ),
      ),
    );
  }
}

