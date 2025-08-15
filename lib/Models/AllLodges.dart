

class AllLodges {
  int ID;
  String Town;
  String Email;
  String Province;
  String LodgeLogo;
  String LodgeName;
  String LodgeAbout;
  String SuburbName;
  double Latitude;
  double Longitude;
  String PhoneNumber;
  String LocationAddress;
  String AccomodationType;

  AllLodges({
    //Key? key,
    required this.ID,
    required this.Town,
    required this.Email,
    required this.Province,
    required this.LodgeLogo,
    required this.LodgeName,
    required this.LodgeAbout,
    required this.SuburbName,
    required this.Latitude,
    required this.Longitude,
    required this.PhoneNumber,
    required this.LocationAddress,
    required this.AccomodationType,
  });

  //: super(key: key);

  factory AllLodges.fromJson(Map<String, dynamic> jsonData) {
    return AllLodges(
      ID: jsonData['ID'],
      Town: jsonData['Town'],
      Email: jsonData['Email'],
      Province: jsonData['Province'],
      LodgeLogo: jsonData['LodgeLogo'],
      LodgeName: jsonData['LodgeName'],
      LodgeAbout: jsonData['LodgeAbout'],
      SuburbName: jsonData['SuburbName'],
      Latitude: jsonData['Latitude'],
      Longitude: jsonData['Longitude'],
      PhoneNumber: jsonData['PhoneNumber'],
      LocationAddress: jsonData['LocationAddress'],
      AccomodationType: jsonData['AccomodationType'],
    );
  }
}