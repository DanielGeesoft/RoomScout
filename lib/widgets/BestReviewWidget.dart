import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:room_scout/Models/AllLodges.dart';
import 'package:room_scout/Services/NetworkHelper.dart';
import 'package:room_scout/widgets/AllLodgesJson.dart';
import 'package:room_scout/widgets/loading_widget.dart';

class BestReviewWidget extends StatefulWidget {
  @override
  _BestReviewWidgetState createState() => _BestReviewWidgetState();
}

class _BestReviewWidgetState extends State<BestReviewWidget> {

  NetworkService get service => GetIt.instance<NetworkService>();

  @override
  Widget build(BuildContext context) {
    // return Container(
    //   height: 400,
    //   width: double.infinity,
    //   child: ListView(
    //     children: <Widget>[
    //       BestFoodTitle(),
    //       FutureBuilder<List<AllLodges>>(
    //         future:service.downloadJSONAllLodgesList(),
    //         builder: (context, snapshot) {
    //           if (snapshot.hasData) {
    //             List<AllLodges>? allLodges = snapshot.data;
    //             return CustomListViewAllLodges(allLodges!,);
    //           } else if (snapshot.hasError) {
    //             return Text('${snapshot.error}');
    //           }
    //           //return  a circular progress indicator.
    //           return LoadingView();
    //         },
    //       ),
    //       // Expanded(
    //       //   child: BestFoodList(),
    //       // )
    //     ],
    //   ),
    // );
    return SizedBox(
      // height: 500,
      height: MediaQuery.of(context).size.height*0.7,
      width: double.infinity,
      child: Column(
        children: <Widget>[
          BestFoodTitle(),
          Expanded(
            child: FutureBuilder<List<AllLodges>>(
              future:service.downloadJSONAllLodgesList(),
              builder: (context, snapshot) {
                if (snapshot.hasData) {
                  List<AllLodges>? allLodges = snapshot.data;
                  return CustomListViewAllLodges(allLodges!,);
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

class BestFoodTitle extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(left: 10, right: 10, top: 5, bottom: 5),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: <Widget>[
          Text(
            "Popular Right Now",
            style: TextStyle(
                fontSize: 15,
                color: Color(0xFF3a3a3b),
                fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );

  }
}

// class BestFoodTiles extends StatelessWidget {
//   String name;
//   String imageUrl;
//   String rating;
//   String numberOfRating;
//   String price;
//   String slug;
//
//   BestFoodTiles(
//       {Key? key,
//       required this.name,
//       required this.imageUrl,
//       required this.rating,
//       required this.numberOfRating,
//       required this.price,
//       required this.slug})
//       : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     return InkWell(
//       onTap: () {},
//       child: Column(
//         children: <Widget>[
//           Container(
//             padding: EdgeInsets.only(left: 10, right: 5, top: 5, bottom: 5),
//             decoration: BoxDecoration(boxShadow: [
//               /* BoxShadow(
//                 color: Color(0xFFfae3e2),
//                 blurRadius: 15.0,
//                 offset: Offset(0, 0.75),
//               ),*/
//             ]),
//             child: Card(
//               semanticContainer: true,
//               clipBehavior: Clip.antiAliasWithSaveLayer,
//               child: Image.asset(
//                 'assets/images/bestfood/' + imageUrl + ".jpeg",
//               ),
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(10.0),
//               ),
//               elevation: 1,
//               margin: EdgeInsets.all(5),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// class BestFoodList extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return ListView(
//       children: <Widget>[
//         BestFoodTiles(
//             name: "Fried Egg",
//             imageUrl: "crossroads",
//             rating: '4.9',
//             numberOfRating: '200',
//             price: '15.06',
//             slug: "fried_egg"),
//         BestFoodTiles(
//             name: "Mixed vegetable",
//             imageUrl: "winzmar",
//             rating: "4.9",
//             numberOfRating: "100",
//             price: "17.03",
//             slug: ""),
//         BestFoodTiles(
//             name: "Salad with chicken meat",
//             imageUrl: "flintstones",
//             rating: "4.0",
//             numberOfRating: "50",
//             price: "11.00",
//             slug: ""),
//         BestFoodTiles(
//             name: "New mixed salad",
//             imageUrl: "lilayi",
//             rating: "4.00",
//             numberOfRating: "100",
//             price: "11.10",
//             slug: ""),
//         BestFoodTiles(
//             name: "Red meat with salad",
//             imageUrl: "lusakabackpackers",
//             rating: "4.6",
//             numberOfRating: "150",
//             price: "12.00",
//             slug: ""),
//         BestFoodTiles(
//             name: "New mixed salad",
//             imageUrl: "palmwood",
//             rating: "4.00",
//             numberOfRating: "100",
//             price: "11.10",
//             slug: ""),
//         BestFoodTiles(
//             name: "Potato with meat fry",
//             imageUrl: "rugems",
//             rating: "4.2",
//             numberOfRating: "70",
//             price: "23.0",
//             slug: ""),
//         BestFoodTiles(
//             name: "Fried Egg",
//             imageUrl: "winzmar",
//             rating: '4.9',
//             numberOfRating: '200',
//             price: '15.06',
//             slug: "fried_egg"),
//         BestFoodTiles(
//             name: "Red meat with salad",
//             imageUrl: "crossroads",
//             rating: "4.6",
//             numberOfRating: "150",
//             price: "12.00",
//             slug: ""),
//         BestFoodTiles(
//             name: "Red meat with salad",
//             imageUrl: "ic_best_food_6",
//             rating: "4.6",
//             numberOfRating: "150",
//             price: "12.00",
//             slug: ""),
//         BestFoodTiles(
//             name: "Red meat with salad",
//             imageUrl: "ic_best_food_7",
//             rating: "4.6",
//             numberOfRating: "150",
//             price: "12.00",
//             slug: ""),
//       ],
//     );
//   }
// }
