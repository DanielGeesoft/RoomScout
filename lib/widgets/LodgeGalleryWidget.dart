import 'dart:ffi';

import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:room_scout/Models/AllLodges.dart';
import 'package:room_scout/Models/Facilities.dart';
import 'package:room_scout/Models/LodgeGallery.dart';
import 'package:room_scout/Models/RoomRates.dart';
import 'package:room_scout/Services/NetworkHelper.dart';
import 'package:room_scout/animation/ScaleRoute.dart';
import 'package:room_scout/pages/LodgeDetailsPage.dart';
import 'package:room_scout/widgets/AllLodgesJson.dart';
import 'package:room_scout/widgets/loading_widget.dart';

class LodgeGalleryWidget extends StatefulWidget {
  @override
  _LodgeGalleryWidgetState createState() => _LodgeGalleryWidgetState();
}

class _LodgeGalleryWidgetState extends State<LodgeGalleryWidget> {
  NetworkService get service => GetIt.instance<NetworkService>();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      // height: 500,
      height: MediaQuery.of(context).size.height * 0.9,
      width: double.infinity,
      child: Column(
        children: <Widget>[
          Expanded(
            child: FutureBuilder<List<LodgeGallery>>(
              future: service.downloadJSONLodgeImagesGalleryList(),
              builder: (context, snapshot) {
                if (snapshot.hasData) {
                  List<LodgeGallery>? lodgegallery = snapshot.data;
                  return LodgeGalleryWidgetItems(
                    lodgegallery!,
                  );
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

class LodgeGalleryWidgetItems extends StatelessWidget {
  late final List<LodgeGallery> lodgegallery;

  LodgeGalleryWidgetItems(this.lodgegallery, {Key? key}) : super(key: key);

  @override
  Widget build(context) {
    return Container(
      child: GridView.builder(
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2, // Number of columns
          crossAxisSpacing: 4.0, // Spacing between columns
          mainAxisSpacing: 4.0, // Spacing between rows
        ),
        itemCount: lodgegallery.length,
        itemBuilder: (context, int currentIndex) {
          return createViewItem(lodgegallery[currentIndex], context);
        },
      ),
    );
  }

  @override
  Widget createViewItem(LodgeGallery lodgegallery, BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
            context, ScaleRoute(page: FullScreenImage(value: lodgegallery)));
      },
      child: Image.network(
        lodgegallery.GalleryImage,
        fit: BoxFit.cover,
      ),
    );
  }
}

class FullScreenImage extends StatefulWidget {
  final LodgeGallery value;

  const FullScreenImage({Key? key, required this.value}) : super(key: key);

  @override
  _FullScreenImageState createState() => _FullScreenImageState();
}

class _FullScreenImageState extends State<FullScreenImage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Full Screen Image'),
      ),
      body: Center(
        child: Image.network(
          widget.value.GalleryImage,
        ),
      ),
    );
  }
}
