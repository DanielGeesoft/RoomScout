import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_phone_direct_caller/flutter_phone_direct_caller.dart';
import 'package:get_it/get_it.dart';
import 'package:room_scout/Models/AllLodges.dart';
import 'package:room_scout/Models/Facilities.dart';
import 'package:room_scout/Services/NetworkHelper.dart';
import 'package:room_scout/animation/ScaleRoute.dart';
import 'package:room_scout/pages/FoodOrderPage.dart';
import 'package:room_scout/widgets/LodgeFacilitiesWidget.dart';
import 'package:room_scout/widgets/LodgeGalleryWidget.dart';
import 'package:room_scout/widgets/LodgeRoomRatesWidget.dart';
import 'package:room_scout/widgets/ProvinceMenus.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:url_launcher/url_launcher_string.dart';
import 'package:whatsapp_unilink/whatsapp_unilink.dart';
import 'package:url_launcher/url_launcher.dart';

class LodgeGalleryPage extends StatefulWidget {


  const LodgeGalleryPage({Key? key,}) : super(key: key);

  @override
  _LodgeGalleryPageState createState() => _LodgeGalleryPageState();
}

class _LodgeGalleryPageState extends State<LodgeGalleryPage> {

  @override
  Widget build(BuildContext context) {
      return Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Color(0xFFFAFAFA),
          elevation: 0,
          leading: IconButton(
            icon: Icon(
              Icons.close,
              color: Color(0xFF3a3737),
            ),
            onPressed: () => Navigator.of(context).pop(),
          ),
          systemOverlayStyle: SystemUiOverlayStyle.dark,
        ),
        body: LodgeGalleryWidget(),
      );
  }

}

