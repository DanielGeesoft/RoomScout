
import 'dart:convert';
import 'package:http/http.dart';
import 'package:room_scout/Models/AccommodationTypes.dart';
import 'package:room_scout/Models/AllLodges.dart';
import 'package:room_scout/Models/Facilities.dart';
import 'package:room_scout/Models/LodgeGallery.dart';
import 'package:room_scout/Models/Provices.dart';
import 'package:room_scout/Models/RoomRates.dart';



class NetworkService{
  late String gvUserID;
  late String gvProjectID;
  late String gvSectionsID;
  late String gvTradesID;
  late String gvResourcePerTradeID;
  late String gvAllResourcesID;
  late String gvLoggedinuser;

  static String gvURL = "https://cost.hatrasoft.net/Functions.php?";


//===========================User login=========================================================
/*  Future<LoginResult> doLogin(String lvUserName, String lvPassword, bool testMode)async{
    LoginResult loginResult;
    if (!testMode) {
      String url = gvURL + "mobilelogin"+
          "&username="+lvUserName+
          "&password="+lvPassword;
      var jsonEndpoint = Uri.parse(url);
      var response = await http.get(
          jsonEndpoint ,
          headers: {
            "Accept": "application/json"
          });
      if (response.statusCode == 200){
        // If server returned 200 OK response, then parse the JSON.
        if (!response.body.contains("{}")){
          log(response.body);
          loginResult = LoginResult.fromJson(json.decode(response.body));
          SharedPreferences appPrefs = await SharedPreferences.getInstance();
          gvUserID = loginResult.ID;
          // gvactive = _loginResult.Active;
          gvLoggedinuser =loginResult.Fullname.toString();
          // gvLoggedinuserGender = _loginResult.Sex.toString();
          appPrefs.setString("userid", loginResult.ID.toString());

        }else{
          loginResult = LoginResult("this.ID", "this.Fullname",  "this.MobileNumber","this.Email", "this.Username", "this.Passowrd", "this.UserTypeID","this.UserType","this.Active");
        }
        return loginResult;
      }else{
        log("Error with http");
        // If the server did not return a 200 OK response, then throw an exception.
        throw Exception('Failed to get user details');
      }
    }else{
      loginResult =  LoginResult( "N/A", "N/A",  "N/A","N/A","N/A","N/A","N/A","N/A","N/A");
      return loginResult;
    }
  }
*/
  // GETTING A LIST OF PROJECTS
  Future<List<AllLodges>> downloadJSONAllLodgesList() async {
    // var jsonEndpoint = Uri.parse(gvURL +"getprojects&userID="+gvUserID+"&search=");
    var jsonEndpoint = Uri.parse("https://api.jsoneditoronline.org/v1/docs/9d043bc02132491eaf1b336724aca908/data");
    final response = await get(jsonEndpoint);

    if (response.statusCode == 200) {
      List spacecrafts = json.decode(response.body);
      // gvProjectID = spacecrafts[0]["ID"].toString();
      // print (gvProjectID);
      return spacecrafts
          .map((spacecraft) => AllLodges.fromJson(spacecraft))
          .toList();
    } else {
      throw Exception('We were not able to successfully download the json data.');
    }
  }

  // GETTING A LIST OF ACCOMMODATION TYPES
  Future<List<Accommodationtypes>> downloadJSONAccommodationTypesList() async {
    // var jsonEndpoint = Uri.parse(gvURL +"getprojects&userID="+gvUserID+"&search=");
    var jsonEndpoint = Uri.parse("https://api.jsoneditoronline.org/v1/docs/a9b4386ce6344d559d54b5ba47abc62b/data");
    final response = await get(jsonEndpoint);

    if (response.statusCode == 200) {
      List spacecrafts = json.decode(response.body);
      // gvProjectID = spacecrafts[0]["ID"].toString();
      // print (gvProjectID);
      return spacecrafts
          .map((spacecraft) => Accommodationtypes.fromJson(spacecraft))
          .toList();
    } else {
      throw Exception('We were not able to successfully download the json data.');
    }
  }

// GETTING FACILITIES PER LODGE ID
  Future<List<Facilities>> downloadJSONLodgeFacilitiesList() async {
    // var jsonEndpoint = Uri.parse(gvURL +"getprojects&userID="+gvUserID+"&search=");
    var jsonEndpoint = Uri.parse("https://api.jsoneditoronline.org/v1/docs/b368a0eccd8345cdb35e94c2d2901830/data");
    final response = await get(jsonEndpoint);

    if (response.statusCode == 200) {
      List spacecrafts = json.decode(response.body);
      // gvProjectID = spacecrafts[0]["ID"].toString();
      // print (gvProjectID);
      return spacecrafts
          .map((spacecraft) => Facilities.fromJson(spacecraft))
          .toList();
    } else {
      throw Exception('We were not able to successfully download the json data.');
    }
  }

  // GETTING ROOM RATES PER LODGE ID
  Future<List<RoomRates>> downloadJSONLodgeRoomRatesList() async {
    // var jsonEndpoint = Uri.parse(gvURL +"getprojects&userID="+gvUserID+"&search=");
    var jsonEndpoint = Uri.parse("https://api.jsoneditoronline.org/v1/docs/41b212fe48de46a4b72c5533af9f21e5/data");
    final response = await get(jsonEndpoint);

    if (response.statusCode == 200) {
      List spacecrafts = json.decode(response.body);
      // gvProjectID = spacecrafts[0]["ID"].toString();
      // print (gvProjectID);
      return spacecrafts
          .map((spacecraft) => RoomRates.fromJson(spacecraft))
          .toList();
    } else {
      throw Exception('We were not able to successfully download the json data.');
    }
  }

  // GETTING ROOM RATES PER LODGE ID
  Future<List<LodgeGallery>> downloadJSONLodgeImagesGalleryList() async {
    // var jsonEndpoint = Uri.parse(gvURL +"getprojects&userID="+gvUserID+"&search=");
    var jsonEndpoint = Uri.parse("https://api.jsoneditoronline.org/v1/docs/506d0d3085db431d839778400594f343/data");
    final response = await get(jsonEndpoint);

    if (response.statusCode == 200) {
      List spacecrafts = json.decode(response.body);
      // gvProjectID = spacecrafts[0]["ID"].toString();
      // print (gvProjectID);
      return spacecrafts
          .map((spacecraft) => LodgeGallery.fromJson(spacecraft))
          .toList();
    } else {
      throw Exception('We were not able to successfully download the json data.');
    }
  }
/*
  //GETTING ALL RESOURCES
  Future<List<AllResources>> FetchAllResources() async {
    //var jsonEndpoint = Uri.parse("https://api.jsoneditoronline.org/v1/docs/e0b70d8581104d798028ee29d596084b/data");
    var jsonEndpoint = Uri.parse(gvURL +"getresources&search=");
    // var url = Uri.parse('https://example.com');
    final response = await get(jsonEndpoint);

    if (response.statusCode == 200) {
      List trades = json.decode(response.body);
      gvAllResourcesID = trades[0]["ID"].toString();
      return trades
          .map((trade) => AllResources.fromJson(trade))
          .toList();
    } else {
      throw Exception('We were not able to successfully download the json models.');
    }
  }

  //GETTING RESOURCES PER TRADE REPORT
  Future<List<ResourcesPerTradeReport>> FetchTradeResourcesReport(String lvSectionID, String lvTradeID, String lvResourceID) async {
    // var jsonEndpoint = Uri.parse("https://cost.hatrasoft.net/Functions.php?GetcostreportByTradeformobileApp=GetcostreportByTradeformobileApp&projectid=6&sectionid=1&tradeid=6&Resourceid=2");
    var jsonEndpoint = Uri.parse(gvURL +"GetcostreportByTradeformobileApp=GetcostreportByTradeformobileApp&projectid="+gvProjectID+"&sectionid="+lvSectionID+"&tradeid="+lvTradeID+"&Resourceid="+lvResourceID+"");
    // var url = Uri.parse('https://example.com');
    final response = await get(jsonEndpoint);

    if (response.statusCode == 200) {
      List trades = json.decode(response.body);
      print(trades);
      //gvTradesID = trades[0]["tradeID"].toString();
      return trades
          .map((trade) => ResourcesPerTradeReport.fromJson(trade))
          .toList();
    } else {
      throw Exception('We were not able to successfully download the json models.');
    }
  }

//====================Add Resource to Trade==========================================
  Future<Map<String, dynamic>?> AddResourcetoTrade(String lvProjectID,String lvSectionID,String lvTradeID,String lvResourceID,String lvQuantity, String lvAmount, String lvUserID)async{
    String _url = gvURL;
    // final mimeTypeData =
    // lookupMimeType(AdvertPic.path, headerBytes: [0xFF, 0xD8])?.split('/');
    var jsonEndpoint = Uri.parse(_url);
    // Intilize the multipart request
    final imageUploadRequest = http.MultipartRequest('POST', jsonEndpoint);
    // Attach the file in the request
    // final picfile = await http.MultipartFile.fromPath(
    //     'AdvertPic', AdvertPic.path, contentType: MediaType(mimeTypeData![0], mimeTypeData[1]));
    // video
    // final videofile = await http.MultipartFile.fromPath('VideoAudioUrl',VideoAudioUrl);
    // imageUploadRequest.files.add(picfile);
    imageUploadRequest.fields['CreateCostReportByTrade'] = "CreateCostReportByTrade";
    imageUploadRequest.fields['projectID'] = lvProjectID;
    imageUploadRequest.fields['sectionID'] = lvSectionID;
    imageUploadRequest.fields['TradeID'] = lvTradeID;
    imageUploadRequest.fields['ResourceID'] = lvResourceID;
    imageUploadRequest.fields['Qty'] = lvQuantity;
    imageUploadRequest.fields['PriceAmount'] = lvAmount;
    imageUploadRequest.fields['CreatedByUserID'] = lvUserID;
    // imageUploadRequest.fields['Eventvenue'] = eventvenue;
    // imageUploadRequest.files.add(videofile);
    try {
      final streamedResponse = await imageUploadRequest.send();
      final response = await http.Response.fromStream(streamedResponse);
      if (response.statusCode != 200) {
        print(response.body);
        return null;
      }
      final Map<String, dynamic> responseData = json.decode(response.body);
      //_resetState();
      return responseData;
    } catch (e) {
      print(e);
      return null;
    }
  }
*/
}