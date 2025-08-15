import 'package:flutter/material.dart';

class ProvinceMenus extends StatefulWidget {
  @override
  _ProvinceMenusState createState() => _ProvinceMenusState();
}

class _ProvinceMenusState extends State<ProvinceMenus> {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 100,
      child: ListView(
        scrollDirection: Axis.horizontal,
        children: <Widget>[
          TopMenuTiles(provincename: "Central", imageUrl: "location", ID: "4"),
          TopMenuTiles(provincename: "Copperbelt", imageUrl: "location", ID: "9"),
          TopMenuTiles(provincename: "Eastern", imageUrl: "location", ID: "2"),
          TopMenuTiles(provincename: "Luapula", imageUrl: "location", ID: "7"),
          TopMenuTiles(provincename: "Lusaka", imageUrl: "location", ID: "6"),
          TopMenuTiles(provincename: "Muchinga", imageUrl: "location", ID: "1"),
          TopMenuTiles(provincename: "North-Western", imageUrl: "location", ID: "10"),
          TopMenuTiles(provincename: "Northern", imageUrl: "location", ID: "5"),
          TopMenuTiles(provincename: "Southern", imageUrl: "location", ID: "3"),
          TopMenuTiles(provincename: "Western", imageUrl: "location", ID: "8"),
        ],
      ),
    );
  }
}

class TopMenuTiles extends StatelessWidget {
  String provincename;
  String imageUrl;
  String ID;

  TopMenuTiles(
      {Key? key,
        required this.provincename,
        required this.imageUrl,
        required this.ID})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {print(ID);
      // var route = MaterialPageRoute(
      //   builder: (BuildContext context) =>
      //       SectionScreen(projects.ID, projects.ProjectName, userid,fullname),
      // );
      // Navigator.of(context).push(route);
        },
      child: Column(
        children: <Widget>[
          Container(
            padding: EdgeInsets.only(left: 10, right: 10, top: 5, bottom: 5),
            decoration: new BoxDecoration(boxShadow: [
              new BoxShadow(
                color: Color(0xFFfae3e2),
                blurRadius: 25.0,
                offset: Offset(0.0, 0.75),
              ),
            ]),
            child: Card(
              // color: Colors.white,
                color: Colors.transparent,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: const BorderRadius.all(
                    Radius.circular(3.0),
                  ),
                ),
                child: Container(
                  width: 50,
                  height: 50,
                  child: Center(
                      child: Image.asset(
                        'assets/images/topmenu/' + imageUrl + ".png",
                        width: 40,
                        height: 40,
                      )),
                )),
          ),
          Text(provincename,
              style: TextStyle(
                  color: Color(0xFF6e6e71),
                  fontSize: 12,
                  fontWeight: FontWeight.w400)),
        ],
      ),
    );
  }
}
