
class Facilities {
  int ID;
  int LodgeID;
  String Facility;
  String FacilityImage;
  String FacilityDescription;

  Facilities({
    //Key? key,
    required this.ID,
    required this.LodgeID,
    required this.Facility,
    required this.FacilityImage,
    required this.FacilityDescription,
  });

  //: super(key: key);

  factory Facilities.fromJson(Map<String, dynamic> jsonData) {
    return Facilities(
      ID: jsonData['ID'],
      LodgeID: jsonData['LodgeID'],
      Facility: jsonData['Facility'],
      FacilityImage: jsonData['FacilityImage'],
      FacilityDescription: jsonData['FacilityDescription'],
    );
  }
}